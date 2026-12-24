import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_primitive_ref/index.dart' as pulumi_primitive_ref_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final res = pulumi_primitive_ref_index.ResourceType('res', args: .new(data: .input(pulumi_primitive_ref_index.Data(boolean: .input(false), float: .input((2.17).toDouble()), integer: .input(-12), string_: .input('Goodbye'), boolArray: .input(<bool>[false, true]), stringMap: .input(<String, String>{'two': 'turtle doves', 'three': 'french hens'}))), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
