import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_primitive/index.dart' as pulumi_primitive_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final res = pulumi_primitive_index.ResourceType('res', args: .new(boolean: .input(true), float: .input((3.14).toDouble()), integer: .input(42), string_: .input('hello'), numberArray: .input(<double>[(-1).toDouble(), (0).toDouble(), (1).toDouble()]), booleanMap: .input(<String, bool>{'t': true, 'f': false}), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
