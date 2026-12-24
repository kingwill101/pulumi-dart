import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_camelnames/cool_module.dart' as pulumi_camelnames_cool_module;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final firstResource = pulumi_camelnames_cool_module.SomeResource('firstResource', args: .new(theInput: .input(true), ));
    final secondResource = pulumi_camelnames_cool_module.SomeResource('secondResource', args: .new(theInput: .input(pulumi.output(firstResource.theOutput).apply<bool>((value) => value is String ? bool.parse((value).toString()) : value as bool)), ));
    final thirdResource = pulumi_camelnames_cool_module.SomeResource('thirdResource', args: .new(theInput: .input(true), resourceName: .input('my-cluster'), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
