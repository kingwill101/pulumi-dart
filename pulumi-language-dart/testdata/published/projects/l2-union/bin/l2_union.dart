import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_union/index.dart' as pulumi_union_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final stringOrIntegerExample1 = pulumi_union_index.Example('stringOrIntegerExample1', args: .new(stringOrIntegerProperty: .input(42), ));
    final stringOrIntegerExample2 = pulumi_union_index.Example('stringOrIntegerExample2', args: .new(stringOrIntegerProperty: .input('forty two'), ));
    final mapMapUnionExample = pulumi_union_index.Example('mapMapUnionExample', args: .new(mapMapUnionProperty: .input(<String, Map<String, dynamic>>{'key1': <String, dynamic>{'key1a': 'value1a'}}), ));
    final stringEnumUnionListExample = pulumi_union_index.Example('stringEnumUnionListExample', args: .new(stringEnumUnionListProperty: .input(<dynamic>['Listen', 'Send', 'NotAnEnumValue']), ));
    final safeEnumExample = pulumi_union_index.Example('safeEnumExample', args: .new(typedEnumProperty: .input('Block'), ));
    final enumOutputExample = pulumi_union_index.EnumOutput('enumOutputExample', args: .new(name: .input('example'), ));
    final outputEnumExample = pulumi_union_index.Example('outputEnumExample', args: .new(typedEnumProperty: .input(pulumi.output(enumOutputExample.type).apply<String>((value) => (value).toString())), ));

    _outputProperties = [
      pulumi.OutputProperty('mapMapUnionOutput', pulumi.output(mapMapUnionExample.mapMapUnionProperty).apply<Object?>((value) => value)),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
