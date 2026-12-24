import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_names/index.dart' as pulumi_names_index;
import 'package:pulumi_names/mod.dart' as pulumi_names_mod;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final res1 = pulumi_names_index.ResMap('res1', args: .new(value: .input(true), ));
    final res2 = pulumi_names_index.ResArray('res2', args: .new(value: .input(true), ));
    final res3 = pulumi_names_index.ResList('res3', args: .new(value: .input(true), ));
    final res4 = pulumi_names_index.ResResource('res4', args: .new(value: .input(true), ));
    final res5 = pulumi_names_mod.ResMod('res5', args: .new(value: .input(true), ));
    final res6 = pulumi_names_mod.Res('res6', args: .new(value: .input(true), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
