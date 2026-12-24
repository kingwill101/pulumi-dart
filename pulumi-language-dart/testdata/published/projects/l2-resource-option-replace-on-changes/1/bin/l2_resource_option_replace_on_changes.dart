import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_replaceonchanges/index.dart' as pulumi_replaceonchanges_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final schemaReplace = pulumi_replaceonchanges_index.ResourceA('schemaReplace', args: .new(value: .input(true), replaceProp: .input(false), ));
    final optionReplace = pulumi_replaceonchanges_index.ResourceB('optionReplace', args: .new(value: .input(false), ), options: pulumi.CustomResourceOptions(replaceOnChanges: ['value'], ));
    final bothReplaceValue = pulumi_replaceonchanges_index.ResourceA('bothReplaceValue', args: .new(value: .input(false), replaceProp: .input(true), ), options: pulumi.CustomResourceOptions(replaceOnChanges: ['value'], ));
    final bothReplaceProp = pulumi_replaceonchanges_index.ResourceA('bothReplaceProp', args: .new(value: .input(true), replaceProp: .input(false), ), options: pulumi.CustomResourceOptions(replaceOnChanges: ['value'], ));
    final regularUpdate = pulumi_replaceonchanges_index.ResourceB('regularUpdate', args: .new(value: .input(false), ));
    final noChange = pulumi_replaceonchanges_index.ResourceB('noChange', args: .new(value: .input(true), ), options: pulumi.CustomResourceOptions(replaceOnChanges: ['value'], ));
    final wrongPropChange = pulumi_replaceonchanges_index.ResourceA('wrongPropChange', args: .new(value: .input(true), replaceProp: .input(false), ), options: pulumi.CustomResourceOptions(replaceOnChanges: ['value'], ));
    final multiplePropReplace = pulumi_replaceonchanges_index.ResourceA('multiplePropReplace', args: .new(value: .input(false), replaceProp: .input(true), ), options: pulumi.CustomResourceOptions(replaceOnChanges: ['value', 'replaceProp'], ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
