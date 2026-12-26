import 'package:pulumi/pulumi.dart';

class AppStack extends Stack {
  AppStack() {
    registerOutputs({'message': Output.create<Object?>('hello from dart')});
  }
}
