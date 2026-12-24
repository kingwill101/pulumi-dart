import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_scalar_returns/index.dart' as pulumi_scalar_returns_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    _outputProperties = [
      pulumi.OutputProperty('secret', pulumi.output(pulumi_scalar_returns_index.invokeSecretOutput(.new(value: .input('goodbye')))).apply<Object?>((value) => value)),
      pulumi.OutputProperty('array', pulumi.output(pulumi_scalar_returns_index.invokeArrayOutput(.new(value: .input('the word')))).apply<Object?>((value) => value)),
      pulumi.OutputProperty('map', pulumi.output(pulumi_scalar_returns_index.invokeMapOutput(.new(value: .input('hello')))).apply<Object?>((value) => value)),
      pulumi.OutputProperty('secretMap', pulumi.output(pulumi_scalar_returns_index.invokeMapOutput(.new(value: .input('secret')))).apply<Object?>((value) => value)),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
