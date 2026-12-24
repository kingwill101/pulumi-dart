import 'package:pulumi/pulumi.dart' as pulumi;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    _outputProperties = [
      pulumi.OutputProperty('expandedMax', pulumi.output(([1, 2, 3]).reduce((left, right) => left > right ? left : right)).apply<Object?>((value) => value)),
      pulumi.OutputProperty('expandedMaxWithPrefix', pulumi.output([0, ...[1, 2, 3]].reduce((left, right) => left > right ? left : right)).apply<Object?>((value) => value)),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
