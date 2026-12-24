import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_plain/index.dart' as pulumi_plain_index;
import 'package:pulumi_primitive/index.dart' as pulumi_primitive_index;
import 'package:pulumi_primitive_ref/index.dart' as pulumi_primitive_ref_index;
import 'package:pulumi_ref_ref/index.dart' as pulumi_ref_ref_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final prim = pulumi_primitive_index.ResourceType('prim', args: .new(boolean: .input(false), float: .input((2.17).toDouble()), integer: .input(-12), string_: .input('Goodbye'), numberArray: .input(<double>[(0).toDouble(), (1).toDouble()]), booleanMap: .input(<String, bool>{'my key': false, 'my.key': true, 'my-key': false, 'my_key': true, 'MY_KEY': false, 'myKey': true}), ));
    final ref = pulumi_primitive_ref_index.ResourceType('ref', args: .new(data: .input(pulumi_primitive_ref_index.Data(boolean: .input(false), float: .input((2.17).toDouble()), integer: .input(-12), string_: .input('Goodbye'), boolArray: .input(<bool>[false, true]), stringMap: .input(<String, String>{'my key': 'one', 'my.key': 'two', 'my-key': 'three', 'my_key': 'four', 'MY_KEY': 'five', 'myKey': 'six'}))), ));
    final rref = pulumi_ref_ref_index.ResourceType('rref', args: .new(data: .input(pulumi_ref_ref_index.Data(innerData: .input(pulumi_ref_ref_index.InnerData(boolean: .input(false), float: .input((-2.17).toDouble()), integer: .input(123), string_: .input('Goodbye'), boolArray: .input(<bool>[]), stringMap: .input(<String, String>{'my key': 'one', 'my.key': 'two', 'my-key': 'three', 'my_key': 'four', 'MY_KEY': 'five', 'myKey': 'six'}))), boolean: .input(true), float: .input((4.5).toDouble()), integer: .input(1024), string_: .input('Hello'), boolArray: .input(<bool>[]), stringMap: .input(<String, String>{'my key': 'one', 'my.key': 'two', 'my-key': 'three', 'my_key': 'four', 'MY_KEY': 'five', 'myKey': 'six'}))), ));
    final plains = pulumi_plain_index.ResourceType('plains', args: .new(data: .input(pulumi_plain_index.Data(innerData: .input(pulumi_plain_index.InnerData(boolean: .input(false), float: .input((2.17).toDouble()), integer: .input(-12), string_: .input('Goodbye'), boolArray: .input(<bool>[false, true]), stringMap: .input(<String, String>{'my key': 'one', 'my.key': 'two', 'my-key': 'three', 'my_key': 'four', 'MY_KEY': 'five', 'myKey': 'six'}))), boolean: .input(true), float: .input((4.5).toDouble()), integer: .input(1024), string_: .input('Hello'), boolArray: .input(<bool>[true, false]), stringMap: .input(<String, String>{'my key': 'one', 'my.key': 'two', 'my-key': 'three', 'my_key': 'four', 'MY_KEY': 'five', 'myKey': 'six'}))), nonPlainData: .input(pulumi_plain_index.Data(innerData: .input(pulumi_plain_index.InnerData(boolean: .input(false), float: .input((2.17).toDouble()), integer: .input(-12), string_: .input('Goodbye'), boolArray: .input(<bool>[false, true]), stringMap: .input(<String, String>{'my key': 'one', 'my.key': 'two', 'my-key': 'three', 'my_key': 'four', 'MY_KEY': 'five', 'myKey': 'six'}))), boolean: .input(true), float: .input((4.5).toDouble()), integer: .input(1024), string_: .input('Hello'), boolArray: .input(<bool>[true, false]), stringMap: .input(<String, String>{'my key': 'one', 'my.key': 'two', 'my-key': 'three', 'my_key': 'four', 'MY_KEY': 'five', 'myKey': 'six'}))), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
