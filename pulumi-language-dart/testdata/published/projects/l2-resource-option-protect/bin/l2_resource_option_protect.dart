import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_simple/index.dart' as pulumi_simple_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final protected = pulumi_simple_index.ResourceType('protected', args: .new(value: .input(true), ), options: pulumi.CustomResourceOptions(protect: true, ));
    final unprotected = pulumi_simple_index.ResourceType('unprotected', args: .new(value: .input(true), ), options: pulumi.CustomResourceOptions(protect: false, ));
    final defaulted = pulumi_simple_index.ResourceType('defaulted', args: .new(value: .input(true), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
