import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_discriminated_union/index.dart' as pulumi_discriminated_union_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final example1 = pulumi_discriminated_union_index.Example('example1', args: .new(unionOf: .input((pulumi_discriminated_union_index.VariantOne(discriminantKind: .input('variant1'), field1: .input('v1 union'))).toMap()), arrayOfUnionOf: .input(<dynamic>[(pulumi_discriminated_union_index.VariantOne(discriminantKind: .input('variant1'), field1: .input('v1 array(union)'))).toMap()]), ));
    final example2 = pulumi_discriminated_union_index.Example('example2', args: .new(unionOf: .input((pulumi_discriminated_union_index.VariantTwo(discriminantKind: .input('variant2'), field2: .input('v2 union'))).toMap()), arrayOfUnionOf: .input(<dynamic>[(pulumi_discriminated_union_index.VariantTwo(discriminantKind: .input('variant2'), field2: .input('v2 array(union)'))).toMap(), (pulumi_discriminated_union_index.VariantOne(discriminantKind: .input('variant1'), field1: .input('v1 array(union)'))).toMap()]), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
