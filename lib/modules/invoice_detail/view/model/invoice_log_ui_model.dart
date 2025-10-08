import 'package:hk_circle/modules/invoice_detail/domain/models/invoice_log_model.dart';

class InvoiceLogUiModel {
  final List<InvoiceLogItemUiModel> items;

  const InvoiceLogUiModel({
    required this.items,
  });

  factory InvoiceLogUiModel.fromModel(InvoiceLogModel model) {
    return InvoiceLogUiModel(
      items: model.data.map(InvoiceLogItemUiModel.fromModel).toList(),
    );
  }

  static InvoiceLogUiModel skeleton() {
    return InvoiceLogUiModel(
      items: List.generate(3, (index) => InvoiceLogItemUiModel.skeleton()),
    );
  }
}

class InvoiceLogItemUiModel {
  final String name;
  final String role;
  final String date;
  final String action;
  final String note;
  final String status;
  final bool isCompleted;

  const InvoiceLogItemUiModel({
    required this.name,
    required this.role,
    required this.date,
    required this.action,
    required this.status,
    required this.isCompleted,
    this.note = '',
  });

  factory InvoiceLogItemUiModel.fromModel(InvoiceLogItemModel model) {
    // Format date from "2025-09-18 13:19:18" to a more readable format
    String formattedDate = _formatDate(model.messageTgl);

    // Clean the message by removing HTML tags
    String cleanMessage = _cleanMessage(model.message);
    List<String> notes = model.message.split('.');
    String note = notes.length > 1 ? notes[1].trim() : '';

    // Determine if the activity is completed based on status
    // 0 = Belum Ditandai (not completed), 1 = Success (completed), 2 = Rejected (completed but failed)
    bool isCompleted = model.status == 1;

    return InvoiceLogItemUiModel(
        name: model.nama.isEmpty ? 'Unknown User' : model.nama,
        role: model.tipeActivity.isEmpty
            ? 'Unknown Activity'
            : model.tipeActivity,
        date: formattedDate,
        action: cleanMessage.isEmpty ? 'No action description' : cleanMessage,
        status: _transformStatus(model.status),
        isCompleted: isCompleted,
        note: note);
  }

  static String _formatDate(String dateTimeString) {
    if (dateTimeString.isEmpty) return '';

    try {
      // Parse the datetime string "2025-09-18 13:19:18"
      final parts = dateTimeString.split(' ');
      if (parts.length != 2) return dateTimeString;

      final dateParts = parts[0].split('-');
      final timeParts = parts[1].split(':');

      if (dateParts.length != 3 || timeParts.length != 3) return dateTimeString;

      final day = dateParts[2];
      final month = _getMonthName(int.parse(dateParts[1]));
      final year = dateParts[0];
      final time = '${timeParts[0]}.${timeParts[1]}';

      return '$day $month $year $time WIB';
    } catch (e) {
      return dateTimeString;
    }
  }

  static String _getMonthName(int month) {
    const months = [
      '',
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    return month >= 1 && month <= 12 ? months[month] : 'Unknown';
  }

  static String _cleanMessage(String message) {
    if (message.isEmpty) return '';

    // Remove HTML tags like </i> and <i>
    String cleaned =
        message.replaceAll(RegExp(r'<[^>]*>'), '').split('.').first;

    return cleaned;
  }

  static String _transformStatus(int status) {
    switch (status) {
      case 0:
        return 'Belum Ditandai';
      case 1:
        return 'Verified';
      case 2:
        return 'Rejected';
      default:
        return 'Belum Ditandai';
    }
  }

  static InvoiceLogItemUiModel skeleton() {
    return const InvoiceLogItemUiModel(
      name: 'Loading...',
      role: 'Loading...',
      date: '01 Januari 2024 12.00 WIB',
      action: 'Loading action...',
      status: 'pending',
      isCompleted: false,
    );
  }
}
