import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_primitive/index.dart' as pulumi_primitive_index;

class PrimitiveComponentArgs {
  final pulumi.Input<bool> boolean;
  final pulumi.Input<double> float;
  final pulumi.Input<int> integer;
  final pulumi.Input<String> string_;

  const PrimitiveComponentArgs({required this.boolean, required this.float, required this.integer, required this.string_, });

  Map<String, dynamic> toMap() => {'boolean': boolean, 'float': float, 'integer': integer, 'string': string_, };
}

class PrimitiveComponent extends pulumi.ComponentResource {

  PrimitiveComponent(String name, {required PrimitiveComponentArgs args, bool registerInputs = true, pulumi.ComponentResourceOptions? options})
      : super('components:index:PrimitiveComponent', name, registerInputs ? pulumi.Input.mapToInputs(args.toMap()) : const {}, options) {
    final res = pulumi_primitive_index.ResourceType(name + '-' + ('res'), args: .new(boolean: .input(pulumi.output(args.boolean).apply<bool>((value) => value is String ? bool.parse((value).toString()) : value as bool)), float: .input(pulumi.output(args.float).apply<double>((value) => value is String ? double.parse((value).toString()) : (value as num).toDouble())), integer: .input(pulumi.output(args.integer).apply<int>((value) => value is String ? int.parse((value).toString()) : (value as num).toInt())), string_: .input(pulumi.output(args.string_).apply<String>((value) => (value).toString())), numberArray: .input(<double>[(-1).toDouble(), (0).toDouble(), (1).toDouble()]), booleanMap: .input(<String, bool>{'t': true, 'f': false}), ), options: pulumi.CustomResourceOptions(parent: this, ));
    registerOutputs({});
  }
}

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final config = pulumi.Config();
    final plainBool = config.requireBoolean('plainBool');
    final plainNumber = config.requireNumber('plainNumber');
    final plainInteger = (config.requireNumber('plainInteger')).toInt();
    final plainString = config.require('plainString');
    final secretBool = pulumi.secret(config.requireBoolean('secretBool')).apply<bool>((value) => value as bool);
    final secretNumber = pulumi.secret(config.requireNumber('secretNumber')).apply<double>((value) => value as double);
    final secretInteger = pulumi.secret((config.requireNumber('secretInteger')).toInt()).apply<int>((value) => value as int);
    final secretString = pulumi.secret(config.require('secretString')).apply<String>((value) => value as String);
    final plain = PrimitiveComponent('plain', args: PrimitiveComponentArgs(boolean: .input(pulumi.output(plainBool).apply<bool>((value) => value as bool)), float: .input(pulumi.output(plainNumber).apply<double>((value) => (value as num).toDouble())), integer: .input(pulumi.output(plainInteger).apply<int>((value) => value as int)), string_: .input(pulumi.output(plainString).apply<String>((value) => value as String)), ));
    final secret = PrimitiveComponent('secret', args: PrimitiveComponentArgs(boolean: .input(pulumi.output(secretBool).apply<bool>((value) => value as bool)), float: .input(pulumi.output(secretNumber).apply<double>((value) => (value as num).toDouble())), integer: .input(pulumi.output(secretInteger).apply<int>((value) => value as int)), string_: .input(pulumi.output(secretString).apply<String>((value) => value as String)), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
