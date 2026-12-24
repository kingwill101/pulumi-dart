import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_simple/index.dart' as pulumi_simple_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final class_ = pulumi_simple_index.ResourceType('class', args: .new(value: .input(true), ));
    final export = pulumi_simple_index.ResourceType('export', args: .new(value: .input(true), ));
    final mod = pulumi_simple_index.ResourceType('mod', args: .new(value: .input(true), ));
    final import = pulumi_simple_index.ResourceType('import', args: .new(value: .input(true), ));
    final object_ = pulumi_simple_index.ResourceType('object', args: .new(value: .input(true), ));
    final self = pulumi_simple_index.ResourceType('self', args: .new(value: .input(true), ));
    final this_ = pulumi_simple_index.ResourceType('this', args: .new(value: .input(true), ));
    final if_ = pulumi_simple_index.ResourceType('if', args: .new(value: .input(true), ));

    _outputProperties = [
      pulumi.OutputProperty('class', pulumi.output(class_).apply<Object?>((value) => value)),
      pulumi.OutputProperty('export', pulumi.output(export).apply<Object?>((value) => value)),
      pulumi.OutputProperty('mod', pulumi.output(mod).apply<Object?>((value) => value)),
      pulumi.OutputProperty('object', pulumi.output(object_).apply<Object?>((value) => value)),
      pulumi.OutputProperty('self', pulumi.output(self).apply<Object?>((value) => value)),
      pulumi.OutputProperty('this', pulumi.output(this_).apply<Object?>((value) => value)),
      pulumi.OutputProperty('if', pulumi.output(if_).apply<Object?>((value) => value)),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
