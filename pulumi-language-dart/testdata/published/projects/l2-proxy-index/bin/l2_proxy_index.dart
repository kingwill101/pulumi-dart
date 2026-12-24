import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_ref_ref/index.dart' as pulumi_ref_ref_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final res = pulumi_ref_ref_index.ResourceType('res', args: .new(data: .input(pulumi_ref_ref_index.Data(innerData: .input(pulumi_ref_ref_index.InnerData(boolean: .input(false), float: .input((2.17).toDouble()), integer: .input(-12), string_: .input('Goodbye'), boolArray: .input(<bool>[false, true]), stringMap: .input(<String, String>{'two': 'turtle doves', 'three': 'french hens'}))), boolean: .input(true), float: .input((4.5).toDouble()), integer: .input(1024), string_: .input('Hello'), boolArray: .input(<bool>[true]), stringMap: .input(<String, String>{'x': '100', 'y': '200'}), innerDataList: .input(<pulumi_ref_ref_index.InnerData>[pulumi_ref_ref_index.InnerData(boolean: .input(false), float: .input((3.14).toDouble()), integer: .input(42), string_: .input('Partridge'), boolArray: .input(<bool>[true]), stringMap: .input(<String, String>{'one': 'in a pear tree'}))]))), ));

    _outputProperties = [
      pulumi.OutputProperty('bool', pulumi.output(res.data.apply<dynamic>((value) => value?.boolean)).apply<Object?>((value) => value)),
      pulumi.OutputProperty('array', pulumi.output(res.data.apply<dynamic>((value) => pulumi.output(value?.boolArray).apply<dynamic>((nested0) => pulumi.indexValue(nested0, 0)))).apply<Object?>((value) => value)),
      pulumi.OutputProperty('map', pulumi.output(res.data.apply<dynamic>((value) => pulumi.output(value?.stringMap).apply<dynamic>((nested0) => pulumi.indexValue(nested0, 'x')))).apply<Object?>((value) => value)),
      pulumi.OutputProperty('nested', pulumi.output(res.data.apply<dynamic>((value) => pulumi.output(value?.innerData).apply<dynamic>((nested0) => pulumi.output(nested0?.stringMap).apply<dynamic>((nested1) => pulumi.indexValue(nested1, 'three'))))).apply<Object?>((value) => value)),
      pulumi.OutputProperty('listIndex', pulumi.output(res.data.apply<dynamic>((value) => pulumi.output(value?.innerDataList).apply<dynamic>((nested0) => pulumi.indexValue(nested0, 0)?.string_))).apply<Object?>((value) => value)),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
