import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_conformance_component/index.dart' as pulumi_conformance_component_index;
import 'package:pulumi_simple/index.dart' as pulumi_simple_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final parent = pulumi_simple_index.ResourceType('parent', args: .new(value: .input(true), ));
    final res = pulumi_conformance_component_index.Simple('res', args: .new(value: .input(true), ), options: pulumi.ComponentResourceOptions(parent: parent, aliases: [pulumi.Alias(noParent: true)], ));
    final simpleResource = pulumi_simple_index.ResourceType('simpleResource', args: .new(value: .input(false), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
