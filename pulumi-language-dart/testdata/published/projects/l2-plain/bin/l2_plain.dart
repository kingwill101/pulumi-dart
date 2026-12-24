import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_plain/index.dart' as pulumi_plain_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final res = pulumi_plain_index.ResourceType('res', args: .new(data: .input(pulumi_plain_index.Data(innerData: .input(pulumi_plain_index.InnerData(boolean: .input(false), float: .input((2.17).toDouble()), integer: .input(-12), string_: .input('Goodbye'), boolArray: .input(<bool>[false, true]), stringMap: .input(<String, String>{'two': 'turtle doves', 'three': 'french hens'}))), boolean: .input(true), float: .input((4.5).toDouble()), integer: .input(1024), string_: .input('Hello'), boolArray: .input(<bool>[true, false]), stringMap: .input(<String, String>{'x': '100', 'y': '200'}))), dataList: .input(<pulumi_plain_index.InnerData>[pulumi_plain_index.InnerData(boolean: .input(true), float: .input((3.14).toDouble()), integer: .input(42), string_: .input('Plain'), boolArray: .input(<bool>[true]), stringMap: .input(<String, String>{'one': 'partridge'}))]), ));
    final emptyListRes = pulumi_plain_index.ResourceType('emptyListRes', args: .new(data: .input(pulumi_plain_index.Data(innerData: .input(pulumi_plain_index.InnerData(boolean: .input(false), float: .input((0).toDouble()), integer: .input(0), string_: .input(''), boolArray: .input(<bool>[]), stringMap: .input(<String, String>{}))), boolean: .input(false), float: .input((0).toDouble()), integer: .input(0), string_: .input(''), boolArray: .input(<bool>[]), stringMap: .input(<String, String>{}))), dataList: .input(<pulumi_plain_index.InnerData>[]), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
