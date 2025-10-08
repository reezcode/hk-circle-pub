import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/foundation.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/network/alert_api_widget.dart';
import 'package:hk_circle/core/network/api_response.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/dev/monitoring/network_interceptor.dart';
import 'package:hk_circle/modules/login/data/sources/local/login_local_datasource.dart';

class RsAPI with DiCore, DiMixin {
  final String baseUrl;

  static final Dio _dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      responseType: ResponseType.json));

  static bool _isShowingUnauthorizedDialog = false;
  static bool _networkInterceptorAdded = false;

  RsAPI(this.baseUrl) {
    _dio.options.baseUrl = baseUrl;

    if (kIsWeb && !_networkInterceptorAdded) {
      _dio.interceptors.add(NetworkMonitorInterceptor());
      _networkInterceptorAdded = true;
    }

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          options.headers['Authorization'] =
              'Bearer ${await LoginLocalDatasource().getToken()}';
          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          if (e.type != DioExceptionType.cancel) {
            if (e.response != null) {
              if (e.response!.statusCode == 401) {
                if (!_isShowingUnauthorizedDialog) {
                  _isShowingUnauthorizedDialog = true;
                  AlertApiWidget.showErrorDialog(
                      context: routerService.context!,
                      message: e.response!.data['message'] ??
                          'Session expired. Please login again.',
                      onPressed: () {
                        _isShowingUnauthorizedDialog = false;
                        routerService.replaceAll([const LoginRoute()]);
                        loginLocalDatasource.clearToken();
                      });
                }
              } else {
                AlertApiWidget.showErrorDialog(
                    context: routerService.context!,
                    message: e.response!.data['message'] ?? 'Terjadi Kesalahan',
                    onPressed: () {
                      routerService.pop();
                    });
              }
            }
          }

          return handler.next(e);
        },
      ),
    );
  }

  /// Normal get data from API with return data type [Map<String, dynamic>]
  Future<ApiResponse<T>> fetch<T>(
      {required String endpoint,
      required T Function(Map<String, dynamic>) fromJson,
      Map<String, dynamic>? data,
      String? token,
      Map<String, dynamic>? otherOptions,
      Map<String, dynamic>? queryParameters,
      CancelToken? cancelToken,
      ProgressCallback? onSendProgress,
      ProgressCallback? onReceiveProgress}) async {
    try {
      final res = await _dio.get(endpoint,
          options: Options(
            headers: {
              'authorization': token,
              if (otherOptions != null) ...otherOptions
            },
            contentType: 'application/json',
          ),
          queryParameters: queryParameters,
          cancelToken: cancelToken,
          onReceiveProgress: onReceiveProgress,
          data: data);
      if (res.statusCode == 200 || res.statusCode == 201) {
        return ApiResponse<T>.success(fromJson.call(res.data));
      } else {
        return ApiResponse<T>.error(
          res.statusCode ?? 500,
          res.data['message'] ?? "No data",
        );
      }
    } catch (e) {
      if (e is DioException && e.response != null) {
        final responseMessage = e.response?.data is Map<String, dynamic>
            ? e.response?.data['message']
            : null;
        return ApiResponse<T>.exception(
            responseMessage ?? e.message ?? "No data");
      }
      return ApiResponse<T>.exception(e.toString());
    }
  }

  // Future<void> download({required String url}) async {
  //   Dio dio = Dio(BaseOptions(headers: {}));
  //   dio.options.headers['Authorization'] =
  //       'Bearer ${await LocalDS().getToken()}';

  //   try {
  //     // Use a compatible directory for iOS
  //     Directory appDirectory = Platform.isAndroid
  //         ? (await getExternalStorageDirectory())!
  //         : await getApplicationDocumentsDirectory();

  //     String? selectedDirectory = await FilePicker.platform.getDirectoryPath();

  //     if (selectedDirectory == null) {
  //       throw Exception('No directory selected');
  //     }

  //     String fileName = url.split('/').last;
  //     String savePath = '$selectedDirectory/$fileName.pdf';

  //     await dio.download(url, savePath, onReceiveProgress: (received, total) {
  //       if (total != -1) {
  //         // Show progress as a percentage
  //         RsToast.show(
  //           ToastificationType.info,
  //           'Downloading',
  //           'Received: ${(received / total * 100).toStringAsFixed(2)}%',
  //         );
  //       }
  //     }).then((val) {
  //       RsToast.show(ToastificationType.success, 'Success', 'File downloaded!');
  //     });
  //   } catch (error) {
  //     RsToast.show(ToastificationType.error, 'Error', error.toString());
  //   }
  // }

  /// POST METHOD
  ///
  /// Post data to API with return data type ResponseModel (success, message, data)
  ///
  /// [data] is required
  Future<ApiResponse<T>> post<T>(
      {required String endpoint,
      Map<String, dynamic>? data,
      String? token,
      required T Function(Map<String, dynamic>) fromJson,
      Map<String, dynamic>? otherOptions,
      Map<String, dynamic>? queryParameters,
      CancelToken? cancelToken,
      ProgressCallback? onSendProgress,
      ProgressCallback? onReceiveProgress}) async {
    try {
      final res = await _dio.post(endpoint,
          options: Options(
            headers: {
              'authorization': token,
            },
            contentType: 'application/json',
          ),
          queryParameters: queryParameters,
          cancelToken: cancelToken,
          onSendProgress: onSendProgress,
          onReceiveProgress: onReceiveProgress,
          data: data);
      if (res.statusCode == 200 || res.statusCode == 201) {
        return ApiResponse<T>.success(fromJson.call(res.data));
      } else {
        return ApiResponse<T>.error(
          res.statusCode ?? 500,
          res.data['message'] ?? "Terjadi kesalahan",
        );
      }
    } catch (e) {
      log(e.toString());
      if (e is DioException && e.response != null) {
        final responseMessage = e.response?.data is Map<String, dynamic>
            ? e.response?.data['message']
            : null;
        return ApiResponse<T>.exception(
            responseMessage ?? e.message ?? "Terjadi kesalahan");
      }
      return ApiResponse<T>.exception(e.toString());
    }
  }

  // /// Upload file to API with return data type ResponseModel (success, message, data)
  // /// [file] is required
  // /// [mediaType] is required
  // Future<UploadModel> upload(
  //     {required String endpoint,
  //     required File file,
  //     Function(FormData)? modifyFormData,
  //     MediaType? mediaType,
  //     String? token,
  //     Map<String, dynamic>? otherOptions,
  //     Map<String, dynamic>? queryParameters,
  //     CancelToken? cancelToken,
  //     ProgressCallback? onSendProgress,
  //     ProgressCallback? onReceiveProgress}) async {
  //   try {
  //     var data = FormData();
  //     data.files.add(MapEntry(
  //       "file",
  //       MultipartFile.fromFileSync(
  //         file.path,
  //         filename: file.path.split(Platform.pathSeparator).last,
  //         contentType: mediaType,
  //       ),
  //     ));
  //     modifyFormData?.call(data);
  //     final res = await _dio.post(endpoint,
  //         options: Options(
  //           headers: {
  //             'authorization': token,
  //             if (otherOptions != null) ...otherOptions
  //           },
  //           contentType: 'application/json',
  //         ),
  //         queryParameters: queryParameters,
  //         cancelToken: cancelToken,
  //         onSendProgress: onSendProgress,
  //         onReceiveProgress: onReceiveProgress,
  //         data: data);
  //     if (res.statusCode == 200 || res.statusCode == 201) {
  //       return UploadModel.fromJson(res.data);
  //     } else {
  //       return UploadModel(
  //         success: false,
  //       );
  //     }
  //   } catch (e) {
  //     return UploadModel(
  //       success: false,
  //     );
  //   }
  // }

  // /// PUT METHOD
  // /// Update data to API with return data type ResponseModel (success, message, data)
  // /// [id] is required
  // /// [data] is required
  // Future<ApiResponse> put(
  //     {required String endpoint,
  //     Map<String, dynamic>? data,
  //     String? token,
  //     String? id,
  //     Map<String, dynamic>? otherOptions,
  //     Map<String, dynamic>? queryParameters,
  //     CancelToken? cancelToken,
  //     ProgressCallback? onSendProgress,
  //     ProgressCallback? onReceiveProgress}) async {
  //   try {
  //     final res = await _dio.put('$endpoint/$id',
  //         options: Options(
  //           headers: {
  //             'authorization': token,
  //             if (otherOptions != null) ...otherOptions
  //           },
  //           contentType: 'application/json',
  //         ),
  //         queryParameters: queryParameters,
  //         cancelToken: cancelToken,
  //         onReceiveProgress: onReceiveProgress,
  //         data: data);
  //     if (res.statusCode == 200 || res.statusCode == 201) {
  //       return ResponseModel.fromJson(res.data);
  //     } else {
  //       return ResponseModel(data: [], success: false, message: "No data");
  //     }
  //   } catch (e) {
  //     return ResponseModel(data: [], success: false, message: "No data");
  //   }
  // }

  // /// PATCH METHOD
  // /// Update partial data to API with return data type ResponseModel (success, message, data)
  // /// [id] is required
  // /// [data] is required
  // Future<ResponseModel> patch(
  //     {required String endpoint,
  //     Map<String, dynamic>? data,
  //     String? token,
  //     String? id,
  //     Map<String, dynamic>? otherOptions,
  //     Map<String, dynamic>? queryParameters,
  //     CancelToken? cancelToken,
  //     ProgressCallback? onSendProgress,
  //     ProgressCallback? onReceiveProgress}) async {
  //   try {
  //     final res = await _dio.patch('$endpoint/$id',
  //         options: Options(
  //           headers: {
  //             'authorization': token,
  //             if (otherOptions != null) ...otherOptions
  //           },
  //           contentType: 'application/json',
  //         ),
  //         queryParameters: queryParameters,
  //         cancelToken: cancelToken,
  //         onReceiveProgress: onReceiveProgress,
  //         data: data);
  //     if (res.statusCode == 200 || res.statusCode == 201) {
  //       return ResponseModel.fromJson(res.data);
  //     } else {
  //       return ResponseModel(data: [], success: false, message: "No data");
  //     }
  //   } catch (e) {
  //     return ResponseModel(data: [], success: false, message: "No data");
  //   }
  // }

  // /// DELETE METHOD
  // /// Delete data from API with return data type ResponseModel (success, message, data)
  // /// [id] is required
  // Future<ResponseModel> delete(
  //     {required String endpoint,
  //     Map<String, dynamic>? data,
  //     String? token,
  //     String? id,
  //     Map<String, dynamic>? otherOptions,
  //     Map<String, dynamic>? queryParameters,
  //     CancelToken? cancelToken,
  //     ProgressCallback? onSendProgress,
  //     ProgressCallback? onReceiveProgress}) async {
  //   try {
  //     final res = await _dio.delete('$endpoint/$id',
  //         options: Options(
  //           headers: {
  //             'authorization': token,
  //             if (otherOptions != null) ...otherOptions
  //           },
  //           contentType: 'application/json',
  //         ),
  //         queryParameters: queryParameters,
  //         cancelToken: cancelToken,
  //         data: data);
  //     if (res.statusCode == 200 || res.statusCode == 201) {
  //       return ResponseModel.fromJson(res.data);
  //     } else {
  //       return ResponseModel(data: [], success: false, message: "No data");
  //     }
  //   } catch (e) {
  //     return ResponseModel(data: [], success: false, message: "No data");
  //   }
  // }
}
