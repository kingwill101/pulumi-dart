import 'package:pulumi/pulumi.dart' as pulumi;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final ref = pulumi.StackReference('ref', args: pulumi.StackReferenceArgs(name: .input('organization/other/dev')));

    _outputProperties = [
      pulumi.OutputProperty('plain', pulumi.output(ref.getOutput(.input('plain'))).apply<Object?>((value) => value)),
      pulumi.OutputProperty('secret', pulumi.output(ref.getOutput(.input('secret'))).apply<Object?>((value) => value)),
      pulumi.OutputProperty('secret_unsecret', pulumi.output(pulumi.unsecret(ref.getOutput(.input('secret')))).apply<Object?>((value) => value)),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
