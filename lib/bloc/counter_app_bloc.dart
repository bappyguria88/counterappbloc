import 'package:bloc/bloc.dart';
import 'counter_app_event.dart';
import 'counter_app_state.dart';


class CounterAppBloc extends Bloc<CounterAppEvent, CounterAppState> {
  CounterAppBloc() : super(CounteAppUpdate(counter: 0,showMessage: false,message: '')) {

    int counter = 0;
    bool showMessage = false;
    String message = '';

    on<Increment>((event, emit){
      if(counter < 100){
        counter = counter + 1;
        emit(CounteAppUpdate(counter: counter,showMessage: false,message: message));
        if(counter == 10){
          showMessage = true;
          message = 'Your Number is 10 ( Good )';
          emit(CounteAppUpdate(counter: counter,showMessage: showMessage,message: message));
        }else if(counter == 20){
          showMessage = true;
          message = 'Your Number is 20 ( Bast )';
          emit(CounteAppUpdate(counter: counter,showMessage: showMessage,message: message));
        }
      }
    });
    on<Decrement>((event,emit){
      if(counter > 0){
        counter = counter -1;
        emit (CounteAppUpdate(counter: counter, showMessage: false,message: message));
        if(counter == 10){
          showMessage = true;
          message = 'Your Number is 10 ( Good )';
          emit(CounteAppUpdate(counter: counter,showMessage: showMessage,message: message));
        }else if(counter == 20){
          showMessage = true;
          message = 'Your Number is 20 ( Bast )';
          emit(CounteAppUpdate(counter: counter,showMessage: showMessage,message: message));
        }
      }
    });
  }
}
