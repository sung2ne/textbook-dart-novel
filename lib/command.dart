
sealed class Command {}

class AddCommand extends Command {
  final String title;
  AddCommand(this.title);
}

class ListCommand extends Command {}

class DoneCommand extends Command {
  final int id;
  DoneCommand(this.id);
}

class DeleteCommand extends Command {
  final int id;
  DeleteCommand(this.id);
}

class ExitCommand extends Command {}

Command? parseCommand(String input) {
  final parts = input.trim().split(RegExp(r'\s+'));
  if (parts.isEmpty) return null;

  final cmd = parts[0].toLowerCase();

  return switch (cmd) {
    'add' when parts.length >= 2 =>
      AddCommand(parts.sublist(1).join(' ')),
    'list' => ListCommand(),
    'done' when parts.length == 2 =>
      DoneCommand(int.tryParse(parts[1]) ?? -1),
    'delete' when parts.length == 2 =>
      DeleteCommand(int.tryParse(parts[1]) ?? -1),
    'exit' => ExitCommand(),
    _ => null,
  };
}
