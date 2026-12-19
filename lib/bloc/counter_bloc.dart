// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intro_to_state_management/bloc/counter_event.dart';
// import 'package:intro_to_state_management/bloc/counter_state.dart';

// class CounterBloc extends Bloc<CounterEvent, CounterState> {
//   int counter = 0;

//   CounterBloc() : super(InitState()) {
//     on<Increment>((event, emit) {
//       counter++;
//       emit(TheCounterChanged(counter: counter));
//     });

//     on<Decrement>((event, emit) {
//       if (counter <= 0) {
//         emit(InitState());
//       } else {
//         counter--;
//         emit(TheCounterChanged(counter: counter));
//       }
//     });

//     on<ResetToZero>((event, emit) {
//       counter = 0;
//       emit(TheCounterChanged(counter: counter));
//     });

//     on<ChangeFromTextField>((event, emit) {
//       var temp = int.tryParse(event.number);
//       if (temp == null) {
//         emit(InitState());
//       } else {
//         if (temp>0) {
          
//         counter = temp;
//         emit(TheCounterChanged(counter: counter));
//         }else {
//           emit(InitState());
//         }
//       }
//     });
//   }
// }
