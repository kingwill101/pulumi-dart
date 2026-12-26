package codegen

import "strings"

// renderDartProgramEntrypoint renders the `bin/main.dart` shim that runs
// the generated stack from `lib/stack.dart`.
func renderDartProgramEntrypoint(program dartProgram) []byte {
	var body strings.Builder
	body.WriteString("import 'package:pulumi/pulumi.dart' as pulumi;\n\n")
	body.WriteString("import '../lib/stack.dart';\n\n")
	body.WriteString("Future<void> main() async {\n")
	if program.NeedsAsyncInitialization {
		body.WriteString("  await pulumi.Deployment.runOrThrow(() async {\n")
		body.WriteString("    final stack = GeneratedStack();\n")
		body.WriteString("    await stack.initialize();\n")
		body.WriteString("  });\n")
	} else {
		body.WriteString("  await pulumi.Deployment.runOrThrow(() => GeneratedStack());\n")
	}
	body.WriteString("}\n")
	return []byte(body.String())
}
