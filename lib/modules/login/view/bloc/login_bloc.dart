import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/modules/login/domain/models/user_model.dart';
import 'package:hk_circle/modules/login/domain/usecases/authenticate_usecase.dart';

part 'login_event.dart';
part 'login_state.dart';

@Controller()
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  @Autowired()
  late AuthenticateUseCase authenticateUseCase;

  LoginBloc() : super(LoginInitial()) {
    on<LoginButtonPressed>(_onLoginButtonPressed);
  }

  Future<void> _onLoginButtonPressed(
    LoginButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    try {
      final user = await authenticateUseCase.call(
        event.username,
        event.password,
      );
      emit(LoginSuccess(user: user));
    } catch (error) {
      emit(LoginFailure(error: error.toString()));
    }
  }
}
