import 'package:bloc/bloc.dart';
import 'package:talker/talker.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver(this._talker);

  final Talker _talker;

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    _talker.verbose(
      '[BLoC] ${bloc.runtimeType}\n'
      '  event : ${transition.event.runtimeType}\n'
      '  state : ${transition.currentState.runtimeType} → ${transition.nextState.runtimeType}',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    _talker.error('[BLoC] ${bloc.runtimeType}', error, stackTrace);
    super.onError(bloc, error, stackTrace);
  }
}
