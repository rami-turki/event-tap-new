import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Prints bloc lifecycle, events, transitions, and errors to the console (debug only).
class AppBlocObserver extends BlocObserver {
  static const _name = 'Bloc';

  void _log(String message) {
    if (kDebugMode) {
      developer.log(message, name: _name);
    }
  }

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    _log('onCreate | ${bloc.runtimeType}');
  }

  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    _log('onEvent | ${bloc.runtimeType} | $event');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    _log(
      'onChange | ${bloc.runtimeType} | ${change.currentState.runtimeType} → ${change.nextState.runtimeType}',
    );
    _log('  current: ${change.currentState}');
    _log('  next:    ${change.nextState}');
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    _log(
      'onTransition | ${bloc.runtimeType} | ${transition.event.runtimeType}',
    );
    _log('  ${transition.currentState} → ${transition.nextState}');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    _log('onError | ${bloc.runtimeType} | $error');
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    _log('onClose | ${bloc.runtimeType}');
    super.onClose(bloc);
  }
}
