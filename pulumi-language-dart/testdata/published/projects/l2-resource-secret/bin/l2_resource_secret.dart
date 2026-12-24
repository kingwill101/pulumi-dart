import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_secret/index.dart' as pulumi_secret_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final res = pulumi_secret_index.ResourceType('res', args: .new(private: .input(pulumi.secretInput(('closed').input())), public: .input('open'), privateData: .input(pulumi.secretInput((pulumi_secret_index.Data(private: ('closed').input(), public: ('open').input())).input())), publicData: .input(pulumi_secret_index.Data(private: ('closed').input(), public: ('open').input())), privateArray: .input(pulumi.secretInput((<String>['closed']).input())), privateMap: .input(pulumi.secretInput((<String, String>{'key': 'closed'}).input())), privateDataArray: .input(pulumi.secretInput((<pulumi_secret_index.Data>[pulumi_secret_index.Data(private: ('closed').input(), public: ('open').input())]).input())), privateDataMap: .input(pulumi.secretInput((<String, pulumi_secret_index.Data>{'key': pulumi_secret_index.Data(private: ('closed').input(), public: ('open').input())}).input())), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
