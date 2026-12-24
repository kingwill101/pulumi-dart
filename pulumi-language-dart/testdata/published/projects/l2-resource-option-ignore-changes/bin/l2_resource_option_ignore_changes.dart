import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_nestedobject/index.dart' as pulumi_nestedobject_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final receiverIgnore = pulumi_nestedobject_index.Receiver('receiverIgnore', args: .new(details: .input(<pulumi_nestedobject_index.Detail>[pulumi_nestedobject_index.Detail(key: ('a').input(), value: ('b').input())]), ), options: pulumi.CustomResourceOptions(ignoreChanges: ['details[0].key'], ));
    final mapIgnore = pulumi_nestedobject_index.MapContainer('mapIgnore', args: .new(tags: .input(<String, String>{'env': 'prod'}), ), options: pulumi.CustomResourceOptions(ignoreChanges: ['tags["env"]', 'tags["with.dot"]', 'tags["with escaped \\""]'], ));
    final noIgnore = pulumi_nestedobject_index.Target('noIgnore', args: .new(name: .input('nothing'), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
