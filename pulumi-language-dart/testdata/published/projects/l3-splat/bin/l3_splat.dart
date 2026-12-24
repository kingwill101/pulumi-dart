import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_nestedobject/index.dart' as pulumi_nestedobject_index;
import 'package:pulumi_optional_primitive_ref/index.dart' as pulumi_optional_primitive_ref_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final source = pulumi_nestedobject_index.Container('source', args: .new(inputs: .input(<String>['a', 'b']), ));
    final sink = pulumi_nestedobject_index.Container('sink', args: .new(inputs: .input(pulumi.output(pulumi.output(source.details).apply((items) => [for (final item in items) item.value])).apply<List<String>>((value) => (value as List).cast<String>())), ));
    final setOptional = pulumi_optional_primitive_ref_index.ResourceType('setOptional', args: .new(data: .input(pulumi_optional_primitive_ref_index.Data()), optionalData: .input(pulumi_optional_primitive_ref_index.Data(string_: ('set').input())), ));
    final unsetOptional = pulumi_optional_primitive_ref_index.ResourceType('unsetOptional', args: .new(data: .input(pulumi_optional_primitive_ref_index.Data()), ));
    final list = pulumi_optional_primitive_ref_index.ResourceType('list', args: .new(data: .input(pulumi_optional_primitive_ref_index.Data()), dataList: .input(<pulumi_optional_primitive_ref_index.Data>[pulumi_optional_primitive_ref_index.Data(string_: ('set').input()), pulumi_optional_primitive_ref_index.Data()]), ));
    final emptyList = pulumi_optional_primitive_ref_index.ResourceType('emptyList', args: .new(data: .input(pulumi_optional_primitive_ref_index.Data()), dataList: .input(<pulumi_optional_primitive_ref_index.Data>[]), ));

    _outputProperties = [
      pulumi.OutputProperty('setOptionalSplat', pulumi.output(pulumi.output(setOptional.optionalData).apply((item) => item == null ? <dynamic>[] : [item.string_])).apply<Object?>((value) => value)),
      pulumi.OutputProperty('unsetOptionalSplat', pulumi.output(pulumi.output(unsetOptional.optionalData).apply((item) => item == null ? <dynamic>[] : [item.string_])).apply<Object?>((value) => value)),
      pulumi.OutputProperty('listSplat', pulumi.output(pulumi.output(list.dataList).apply((items) => [for (final item in (items ?? const [])) item.string_])).apply<Object?>((value) => value)),
      pulumi.OutputProperty('emptyListSplat', pulumi.output(pulumi.output(emptyList.dataList).apply((items) => [for (final item in (items ?? const [])) item.string_])).apply<Object?>((value) => value)),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
