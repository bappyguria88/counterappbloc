abstract class CounterAppState{

}
class CounteAppUpdate extends CounterAppState{
  final int counter;
   bool showMessage;
   final String message;
   CounteAppUpdate({required this.counter,   required this.showMessage,required this.message, });

}



