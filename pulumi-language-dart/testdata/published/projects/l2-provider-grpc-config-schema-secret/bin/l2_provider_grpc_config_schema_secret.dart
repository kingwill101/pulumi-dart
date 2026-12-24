import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_config_grpc/index.dart' as pulumi_config_grpc_index;
import 'package:pulumi_config_grpc/providers.dart' as pulumi_config_grpc_providers;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final configGrpcProvider = pulumi_config_grpc_providers.ProviderProvider('config_grpc_provider', args: .new(secretString1: pulumi.secretInput(.input('SECRET')), secretInt1: pulumi.secretInput(.input(16)), secretNum1: pulumi.secretInput(.input((123456.789).toDouble())), secretBool1: pulumi.secretInput(.input(true)), listSecretString1: pulumi.secretInput(.input(<String>['SECRET', 'SECRET2'])), mapSecretString1: pulumi.secretInput(.input(<String, String>{'key1': 'SECRET', 'key2': 'SECRET2'})), objSecretString1: pulumi.secretInput(.input(pulumi_config_grpc_index.TsecretString1(secretX: .input('SECRET')))), ));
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
