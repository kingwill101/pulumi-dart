/// Tiny program compiled by the pulumi_dart_build server-exe example.
///
/// The greeting arrives via `--define=GREETING=...` from the stack.
const greeting = String.fromEnvironment('GREETING', defaultValue: 'hello');

void main() {
  print(greeting);
}
