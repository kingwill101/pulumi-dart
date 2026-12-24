import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_primitive_defaults/index.dart' as pulumi_primitive_defaults_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final resExplicit = pulumi_primitive_defaults_index.ResourceType('resExplicit', args: .new(boolean: .input(true), float: .input((3.14).toDouble()), integer: .input(42), string_: .input('hello'), ));
    final resDefaulted = pulumi_primitive_defaults_index.ResourceType('resDefaulted');

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
