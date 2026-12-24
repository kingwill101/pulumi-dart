import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_optional_primitive_ref/index.dart' as pulumi_optional_primitive_ref_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final setRes = pulumi_optional_primitive_ref_index.ResourceType('setRes', args: pulumi_optional_primitive_ref_index.ResourceArgs(data: pulumi.Input.asInput(pulumi_optional_primitive_ref_index.Data(boolean: (true).input(), float: ((3.14).toDouble()).input(), integer: (42).input(), string_: ('hello').input(), numberArray: (<double>[(-1).toDouble(), (0).toDouble(), (1).toDouble()]).input(), booleanMap: (<String, bool>{'t': true, 'f': false}).input())), optionalData: pulumi.Input.asInput(pulumi_optional_primitive_ref_index.Data(string_: ('optional parent').input())), ));
    final unsetRes = pulumi_optional_primitive_ref_index.ResourceType('unsetRes', args: pulumi_optional_primitive_ref_index.ResourceArgs(data: pulumi.Input.asInput(pulumi_optional_primitive_ref_index.Data()), ));
    final fromNestedOptional = pulumi_optional_primitive_ref_index.ResourceType('fromNestedOptional', args: pulumi_optional_primitive_ref_index.ResourceArgs(data: pulumi.Input.asInput(pulumi_optional_primitive_ref_index.Data(string_: (pulumi.output(setRes.optionalData.apply<dynamic>((value) => value?.string_)).apply<String?>((value) => value == null ? null : (value).toString())).input())), ));
    final optionalLists = [setRes.data.apply<dynamic>((value) => value?.numberArray), unsetRes.data.apply<dynamic>((value) => value?.numberArray)];
    final fromOptionalLists = pulumi_optional_primitive_ref_index.ResourceType('fromOptionalLists', args: pulumi_optional_primitive_ref_index.ResourceArgs(data: pulumi.Input.asInput(pulumi_optional_primitive_ref_index.Data(numberArray: (pulumi.output(pulumi.output(optionalLists).apply<dynamic>((value) => pulumi.indexValue(value, 0))).apply<List<double>?>((value) => value == null ? null : (value as List).map<double>((item) => (item as num).toDouble()).toList())).input())), ));

    _outputProperties = [
      pulumi.OutputProperty('setBoolean', pulumi.output(setRes.data.apply<dynamic>((value) => value?.boolean)).apply<Object?>((value) => value)),
      pulumi.OutputProperty('setFloat', pulumi.output(setRes.data.apply<dynamic>((value) => value?.float)).apply<Object?>((value) => value)),
      pulumi.OutputProperty('setInteger', pulumi.output(setRes.data.apply<dynamic>((value) => value?.integer)).apply<Object?>((value) => value)),
      pulumi.OutputProperty('setString', pulumi.output(setRes.data.apply<dynamic>((value) => value?.string_)).apply<Object?>((value) => value)),
      pulumi.OutputProperty('setNumberArray', pulumi.output(setRes.data.apply<dynamic>((value) => value?.numberArray)).apply<Object?>((value) => value)),
      pulumi.OutputProperty('setBooleanMap', pulumi.output(setRes.data.apply<dynamic>((value) => value?.booleanMap)).apply<Object?>((value) => value)),
      pulumi.OutputProperty('unsetBoolean', pulumi.output(pulumi.output(pulumi.output([unsetRes.data.apply<dynamic>((value) => value?.boolean), null]).apply<dynamic>((values) => (values[0] == values[1]))).apply<dynamic>((value) => value ? 'null' : 'not null')).apply<Object?>((value) => value)),
      pulumi.OutputProperty('unsetFloat', pulumi.output(pulumi.output(pulumi.output([unsetRes.data.apply<dynamic>((value) => value?.float), null]).apply<dynamic>((values) => (values[0] == values[1]))).apply<dynamic>((value) => value ? 'null' : 'not null')).apply<Object?>((value) => value)),
      pulumi.OutputProperty('unsetInteger', pulumi.output(pulumi.output(pulumi.output([unsetRes.data.apply<dynamic>((value) => value?.integer), null]).apply<dynamic>((values) => (values[0] == values[1]))).apply<dynamic>((value) => value ? 'null' : 'not null')).apply<Object?>((value) => value)),
      pulumi.OutputProperty('unsetString', pulumi.output(pulumi.output(pulumi.output([unsetRes.data.apply<dynamic>((value) => value?.string_), null]).apply<dynamic>((values) => (values[0] == values[1]))).apply<dynamic>((value) => value ? 'null' : 'not null')).apply<Object?>((value) => value)),
      pulumi.OutputProperty('unsetNumberArray', pulumi.output(pulumi.output(pulumi.output([unsetRes.data.apply<dynamic>((value) => value?.numberArray), null]).apply<dynamic>((values) => (values[0] == values[1]))).apply<dynamic>((value) => value ? 'null' : 'not null')).apply<Object?>((value) => value)),
      pulumi.OutputProperty('unsetBooleanMap', pulumi.output(pulumi.output(pulumi.output([unsetRes.data.apply<dynamic>((value) => value?.booleanMap), null]).apply<dynamic>((values) => (values[0] == values[1]))).apply<dynamic>((value) => value ? 'null' : 'not null')).apply<Object?>((value) => value)),
      pulumi.OutputProperty('setOptionalData', pulumi.output(pulumi.output(pulumi.output([setRes.optionalData, null]).apply<dynamic>((values) => (values[0] == values[1]))).apply<dynamic>((value) => value ? 'null' : 'not null')).apply<Object?>((value) => value)),
      pulumi.OutputProperty('unsetOptionalData', pulumi.output(pulumi.output(pulumi.output([unsetRes.optionalData, null]).apply<dynamic>((values) => (values[0] == values[1]))).apply<dynamic>((value) => value ? 'null' : 'not null')).apply<Object?>((value) => value)),
      pulumi.OutputProperty('tupleOfOptional', pulumi.output([setRes.data.apply<dynamic>((value) => value?.string_), unsetRes.data.apply<dynamic>((value) => value?.string_)]).apply<Object?>((value) => value)),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
