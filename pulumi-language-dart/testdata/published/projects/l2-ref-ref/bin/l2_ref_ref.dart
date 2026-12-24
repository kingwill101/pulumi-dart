import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_ref_ref/index.dart' as pulumi_ref_ref_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final res = pulumi_ref_ref_index.ResourceType('res', args: .new(data: .input(pulumi_ref_ref_index.Data(innerData: .input(pulumi_ref_ref_index.InnerData(boolean: .input(false), float: .input((2.17).toDouble()), integer: .input(-12), string_: .input('Goodbye'), boolArray: .input(<bool>[false, true]), stringMap: .input(<String, String>{'two': 'turtle doves', 'three': 'french hens'}))), boolean: .input(true), float: .input((4.5).toDouble()), integer: .input(1024), string_: .input('Hello'), boolArray: .input(<bool>[]), stringMap: .input(<String, String>{'x': '100', 'y': '200'}))), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
