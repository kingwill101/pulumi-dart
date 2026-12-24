import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_secret/index.dart' as pulumi_secret_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final res = pulumi_secret_index.ResourceType('res', args: .new(private: pulumi.secretInput(.input('closed')), public: .input('open'), privateData: pulumi.secretInput(.input(pulumi_secret_index.Data(private: .input('closed'), public: .input('open')))), publicData: .input(pulumi_secret_index.Data(private: .input('closed'), public: .input('open'))), privateArray: pulumi.secretInput(.input(<String>['closed'])), privateMap: pulumi.secretInput(.input(<String, String>{'key': 'closed'})), privateDataArray: pulumi.secretInput(.input(<pulumi_secret_index.Data>[pulumi_secret_index.Data(private: .input('closed'), public: .input('open'))])), privateDataMap: pulumi.secretInput(.input(<String, pulumi_secret_index.Data>{'key': pulumi_secret_index.Data(private: .input('closed'), public: .input('open'))})), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
