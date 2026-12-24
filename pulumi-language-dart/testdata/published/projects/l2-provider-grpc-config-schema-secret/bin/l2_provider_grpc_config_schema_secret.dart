import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_config_grpc/index.dart' as pulumi_config_grpc_index;
import 'package:pulumi_config_grpc/providers.dart' as pulumi_config_grpc_providers;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final configGrpcProvider = pulumi_config_grpc_providers.ProviderProvider('config_grpc_provider', args: .new(secretString1: .input(pulumi.secretInput(('SECRET').input())), secretInt1: .input(pulumi.secretInput((16).input())), secretNum1: .input(pulumi.secretInput(((123456.789).toDouble()).input())), secretBool1: .input(pulumi.secretInput((true).input())), listSecretString1: .input(pulumi.secretInput((<String>['SECRET', 'SECRET2']).input())), mapSecretString1: .input(pulumi.secretInput((<String, String>{'key1': 'SECRET', 'key2': 'SECRET2'}).input())), objSecretString1: .input(pulumi.secretInput((pulumi_config_grpc_index.TsecretString1(secretX: ('SECRET').input())).input())), ));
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
