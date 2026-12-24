import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_simple_invoke/index.dart' as pulumi_simple_invoke_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final res = pulumi_simple_invoke_index.StringResource('res', args: .new(text: .input('hello'), ));

    _outputProperties = [
      pulumi.OutputProperty('outputInput', pulumi.output(pulumi_simple_invoke_index.myInvokeOutput(.new(value: .input(pulumi.output(res.text).apply<String>((value) => (value).toString())))).apply<dynamic>((value) => value.result)).apply<Object?>((value) => value)),
      pulumi.OutputProperty('nestedOutputInput', pulumi.output(pulumi_simple_invoke_index.echoMapOutput(.new(stringMap: .input(pulumi.inputMap<String>(<String, pulumi.Input<String>>{'text': .input(pulumi.output(res.text).apply<String>((value) => (value).toString()))}) as pulumi.Input<Map<String, String>>))).apply<dynamic>((value) => pulumi.indexValue(value.stringMap, 'text'))).apply<Object?>((value) => value)),
      pulumi.OutputProperty('unit', pulumi.output(pulumi_simple_invoke_index.unitOutput().apply<dynamic>((value) => value.result)).apply<Object?>((value) => value)),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
