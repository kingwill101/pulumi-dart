import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_primitive/index.dart' as pulumi_primitive_index;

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
    final plain = pulumi_primitive_index.ResourceType('plain', args: .new(boolean: .input(plainBool), float: .input((plainNumber).toDouble()), integer: .input(plainInteger), string_: .input(plainString), numberArray: .input(<double>[(-1).toDouble(), (0).toDouble(), (1).toDouble()]), booleanMap: .input(<String, bool>{'t': true, 'f': false}), ));
    final secret = pulumi_primitive_index.ResourceType('secret', args: .new(boolean: .input(pulumi.output(secretBool).apply<bool>((value) => value is String ? bool.parse((value).toString()) : value as bool)), float: .input(pulumi.output(secretNumber).apply<double>((value) => value is String ? double.parse((value).toString()) : (value as num).toDouble())), integer: .input(pulumi.output(secretInteger).apply<int>((value) => value is String ? int.parse((value).toString()) : (value as num).toInt())), string_: .input(pulumi.output(secretString).apply<String>((value) => (value).toString())), numberArray: .input(<double>[(-2).toDouble(), (0).toDouble(), (2).toDouble()]), booleanMap: .input(<String, bool>{'t': true, 'f': false}), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
