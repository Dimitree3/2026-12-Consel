// --------- Abstract Syntax ---------
// --------- Program
class Program {
  String type = 'Program';
  Command? body;
  Program(this.body);
}

// --------- Declarations
sealed class Declaration {}

class ConstDecl extends Declaration {
  String name = "";
  int value = 0;
  ConstDecl(this.name, this.value);
}

class VarDecl extends Declaration {
  String name = "";
  VarDecl(this.name);
}

// --------- Expressions
sealed class Expression {}

class Binop extends Expression {
  String operator = '';
  Expression le;
  Expression re;
  Binop(this.operator, this.le, this.re);
}

class Var extends Expression {
  String name = '';
  Var(this.name);
}

class Const extends Expression {
  int value = 0;
  Const(this.value);
}

// --------- Commands
sealed class Command {}

class Bloc extends Command {
  List<Declaration> decls = [];
  List<Command> coms = [];
  Bloc(this.decls, this.coms);
}

class Seq extends Command {
  List<Command> coms = [];
  Seq(this.coms);
}

class Ass extends Command {
  String name = '';
  Expression? rhs;
  Ass(this.name, this.rhs);
}

class Whi extends Command {
  Expression? test;
  Command? body;
  Whi(this.test, this.body);
}
