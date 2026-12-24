import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_discriminated_union_many/index.dart' as pulumi_discriminated_union_many_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final example1 = pulumi_discriminated_union_many_index.Example('example1', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant1(discriminantKind: .input('variant1'), payload: .input('p1'), extra: .input('e1'))).toMap()), ));
    final example2 = pulumi_discriminated_union_many_index.Example('example2', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant2(discriminantKind: .input('variant2'), payload: .input('p2'), extra: .input('e2'))).toMap()), ));
    final example3 = pulumi_discriminated_union_many_index.Example('example3', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant3(discriminantKind: .input('variant3'), payload: .input('p3'), count: .input(3))).toMap()), ));
    final example4 = pulumi_discriminated_union_many_index.Example('example4', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant4(discriminantKind: .input('variant4'), payload: .input('p4'), enabled: .input(true))).toMap()), ));
    final example5 = pulumi_discriminated_union_many_index.Example('example5', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant5(discriminantKind: .input('variant5'), payload: .input('p5'), label: .input('l5'))).toMap()), ));
    final example6 = pulumi_discriminated_union_many_index.Example('example6', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant6(discriminantKind: .input('variant6'), payload: .input('p6'), code: .input(6))).toMap()), ));
    final example7 = pulumi_discriminated_union_many_index.Example('example7', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant7(discriminantKind: .input('variant7'), payload: .input('p7'), message: .input('m7'))).toMap()), ));
    final example8 = pulumi_discriminated_union_many_index.Example('example8', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant8(discriminantKind: .input('variant8'), payload: .input('p8'), size: .input(8))).toMap()), ));
    final example9 = pulumi_discriminated_union_many_index.Example('example9', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant9(discriminantKind: .input('variant9'), payload: .input('p9'), flag: .input(false))).toMap()), ));
    final example10 = pulumi_discriminated_union_many_index.Example('example10', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant10(discriminantKind: .input('variant10'), payload: .input('p10'), note: .input('n10'))).toMap()), ));
    final subset1 = pulumi_discriminated_union_many_index.SubsetExample('subset1', args: .new(unionOf: .input((pulumi_discriminated_union_many_index.Variant3(discriminantKind: .input('variant3'), payload: .input('sp'), count: .input(33))).toMap()), ));
    final example11 = pulumi_discriminated_union_many_index.Example('example11', args: .new(unionOf: .input(subset1.unionOf), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
