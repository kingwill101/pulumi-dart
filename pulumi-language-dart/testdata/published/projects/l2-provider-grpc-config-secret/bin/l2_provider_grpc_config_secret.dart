import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_config_grpc/index.dart' as pulumi_config_grpc_index;
import 'package:pulumi_config_grpc/providers.dart' as pulumi_config_grpc_providers;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final configGrpcProvider = pulumi_config_grpc_providers.ProviderProvider('config_grpc_provider', args: .new(string1: .input(pulumi.output(pulumi_config_grpc_index.toSecretOutput(pulumi_config_grpc_index.ToSecretArgs(string1: .input('SECRET'))).apply<dynamic>((value) => value.string1)).apply<String?>((value) => value == null ? null : (value).toString())), int1: .input(pulumi.output(pulumi_config_grpc_index.toSecretOutput(pulumi_config_grpc_index.ToSecretArgs(int1: .input(1234567890))).apply<dynamic>((value) => value.int1)).apply<int?>((value) => value == null ? null : value is String ? int.parse((value).toString()) : (value as num).toInt())), num1: .input(pulumi.output(pulumi_config_grpc_index.toSecretOutput(pulumi_config_grpc_index.ToSecretArgs(num1: .input((123456.789).toDouble()))).apply<dynamic>((value) => value.num1)).apply<double?>((value) => value == null ? null : value is String ? double.parse((value).toString()) : (value as num).toDouble())), bool1: .input(pulumi.output(pulumi_config_grpc_index.toSecretOutput(pulumi_config_grpc_index.ToSecretArgs(bool1: .input(true))).apply<dynamic>((value) => value.bool1)).apply<bool?>((value) => value == null ? null : value is String ? bool.parse((value).toString()) : value as bool)), listString1: .input(pulumi.output(pulumi_config_grpc_index.toSecretOutput(pulumi_config_grpc_index.ToSecretArgs(listString1: .input(<String>['SECRET', 'SECRET2']))).apply<dynamic>((value) => value.listString1)).apply<List<String>?>((value) => value == null ? null : (value as List).cast<String>())), listString2: .input(pulumi.inputList<String>(<pulumi.Input<String>>[.input('VALUE'), .input(pulumi.output(pulumi_config_grpc_index.toSecretOutput(pulumi_config_grpc_index.ToSecretArgs(string1: .input('SECRET'))).apply<dynamic>((value) => value.string1)).apply<String>((value) => (value).toString()))]) as pulumi.Input<List<String>>), mapString2: .input(pulumi.inputMap<String>(<String, pulumi.Input<String>>{'key1': .input('value1'), 'key2': .input(pulumi.output(pulumi_config_grpc_index.toSecretOutput(pulumi_config_grpc_index.ToSecretArgs(string1: .input('SECRET'))).apply<dynamic>((value) => value.string1)).apply<String>((value) => (value).toString()))}) as pulumi.Input<Map<String, String>>), objString2: .input(pulumi_config_grpc_index.Tstring2(x: .input(pulumi.output(pulumi_config_grpc_index.toSecretOutput(pulumi_config_grpc_index.ToSecretArgs(string1: .input('SECRET'))).apply<dynamic>((value) => value.string1)).apply<String?>((value) => value == null ? null : (value).toString())))), ));
    final config = pulumi_config_grpc_index.ConfigFetcher('config', options: pulumi.CustomResourceOptions(provider: configGrpcProvider, ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
