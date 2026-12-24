import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_component/index.dart' as pulumi_component_index;
import 'package:pulumi_simple/index.dart' as pulumi_simple_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final parent = pulumi_simple_index.ResourceType('parent', args: .new(value: .input(true), ));
    final aliasURN = pulumi_simple_index.ResourceType('aliasURN', args: .new(value: .input(true), ));
    final aliasName = pulumi_simple_index.ResourceType('aliasName', args: .new(value: .input(true), ));
    final aliasNoParent = pulumi_simple_index.ResourceType('aliasNoParent', args: .new(value: .input(true), ));
    final aliasParent = pulumi_simple_index.ResourceType('aliasParent', args: .new(value: .input(true), ), options: pulumi.CustomResourceOptions(parent: aliasURN, ));
    final aliasType = pulumi_component_index.Custom('aliasType', args: .new(value: .input('true'), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
