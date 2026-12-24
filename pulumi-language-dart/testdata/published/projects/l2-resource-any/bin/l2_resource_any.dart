import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_any_handled/index.dart' as pulumi_any_handled_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final aString = pulumi_any_handled_index.ResourceType('aString', args: .new(value: .input('a string'), ));
    final aBoolean = pulumi_any_handled_index.ResourceType('aBoolean', args: .new(value: .input(true), ));
    final aNumber = pulumi_any_handled_index.ResourceType('aNumber', args: .new(value: .input(42), ));
    final aList = pulumi_any_handled_index.ResourceType('aList', args: .new(value: .input([1, true, 'three']), ));
    final anObject = pulumi_any_handled_index.ResourceType('anObject', args: .new(value: .input({'key': 'value', 'nested': {'count': 1}}), ));
    final anAsset = pulumi_any_handled_index.ResourceType('anAsset', args: .new(value: .input(pulumi.StringAsset('the asset contents')), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
