import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_simple/index.dart' as pulumi_simple_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final targetOnly = pulumi_simple_index.ResourceType('targetOnly', args: .new(value: .input(true), ));
    final dep = pulumi_simple_index.ResourceType('dep', args: .new(value: .input(true), ));
    final unrelated = pulumi_simple_index.ResourceType('unrelated', args: .new(value: .input(true), ), options: pulumi.CustomResourceOptions(dependsOn: [dep], ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
