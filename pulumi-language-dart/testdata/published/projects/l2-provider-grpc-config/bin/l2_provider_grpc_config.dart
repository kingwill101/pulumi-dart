import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_config_grpc/index.dart' as pulumi_config_grpc_index;
import 'package:pulumi_config_grpc/providers.dart' as pulumi_config_grpc_providers;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final configGrpcProvider = pulumi_config_grpc_providers.ProviderProvider('config_grpc_provider', args: .new(string1: .input(''), string2: .input('x'), string3: .input('{}'), int1: .input(0), int2: .input(42), num1: .input((0).toDouble()), num2: .input((42.42).toDouble()), bool1: .input(true), bool2: .input(false), listString1: .input(<String>[]), listString2: .input(<String>['', 'foo']), listInt1: .input(<int>[1, 2]), mapString1: .input(<String, String>{}), mapString2: .input(<String, String>{'key1': 'value1', 'key2': 'value2'}), mapInt1: .input(<String, int>{'key1': 0, 'key2': 42}), objString1: .input(pulumi_config_grpc_index.Tstring1()), objString2: .input(pulumi_config_grpc_index.Tstring2(x: ('x-value').input())), objInt1: .input(pulumi_config_grpc_index.Tint1(x: (42).input())), ));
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
