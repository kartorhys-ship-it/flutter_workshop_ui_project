import 'package:flutter/material.dart';

const orange = Color(0xffff9410);
const gold = Color(0xff946200);
const demoCode = '1234';

void showPage(BuildContext context, Widget page, {String? name}) =>
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: RouteSettings(name: name),
        builder: (_) => page,
      ),
    );

void message(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

class WorkshopScreen extends StatelessWidget {
  const WorkshopScreen({
    super.key,
    required this.content,
    this.header = 0,
    this.back = false,
    this.footer,
  });
  final List<Widget> content;
  final double header;
  final bool back;
  final Widget? footer;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 430,
                minHeight: constraints.maxHeight,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      if (header > 0)
                        LayoutBuilder(
                          builder: (context, size) => Stack(
                            children: [
                              Image.asset(
                                'assets/img_orange2.png',
                                width: size.maxWidth,
                                height: size.maxWidth * header / 360,
                                alignment: Alignment.bottomCenter,
                                fit: BoxFit.cover,
                              ),
                              if (back)
                                const Positioned(
                                  left: 10,
                                  top: 10,
                                  child: BackControl(),
                                ),
                            ],
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: content,
                        ),
                      ),
                    ],
                  ),
                  if (footer != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 12, 30, 14),
                      child: footer!,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class BackControl extends StatelessWidget {
  const BackControl({super.key});
  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: 'Back',
    onPressed: () => Navigator.maybePop(context),
    style: IconButton.styleFrom(backgroundColor: const Color(0xfffff2c8)),
    icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: gold),
  );
}

class ActionButton extends StatelessWidget {
  const ActionButton(this.text, this.action, {super.key, this.arrow = false});
  final String text;
  final VoidCallback action;
  final bool arrow;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 50,
    width: double.infinity,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: orange,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
      onPressed: action,
      child: arrow
          ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text(text), const Icon(Icons.chevron_right)],
            )
          : Text(text),
    ),
  );
}

String? requiredField(String? value) =>
    (value ?? '').trim().isEmpty ? 'This field is required' : null;

String? emailField(String? value) =>
    RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch((value ?? '').trim())
    ? null
    : 'Enter a valid email address';

class AccountField extends StatefulWidget {
  const AccountField(
    this.hint, {
    super.key,
    this.password = false,
    this.reveal = false,
    this.keyboard,
    this.validator = requiredField,
    this.controller,
  });
  final String hint;
  final bool password;
  final bool reveal;
  final TextInputType? keyboard;
  final FormFieldValidator<String> validator;
  final TextEditingController? controller;

  @override
  State<AccountField> createState() => _AccountFieldState();
}

class _AccountFieldState extends State<AccountField> {
  bool visible = false;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      keyboardType: widget.keyboard,
      obscureText: widget.password && !visible,
      autocorrect: !widget.password,
      enableSuggestions: !widget.password,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: const TextStyle(fontSize: 12),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 12,
        ),
        isDense: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        suffixIcon: widget.reveal
            ? IconButton(
                tooltip: visible ? 'Hide password' : 'Show password',
                onPressed: () => setState(() => visible = !visible),
                icon: Icon(
                  visible ? Icons.visibility : Icons.visibility_off,
                  size: 20,
                ),
              )
            : null,
      ),
    ),
  );
}

class AccountTitle extends StatelessWidget {
  const AccountTitle(this.title, this.subtitle, {super.key});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 31, fontWeight: FontWeight.w900),
      ),
      Text(
        subtitle,
        style: const TextStyle(fontSize: 18),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 20),
    ],
  );
}

class AccountLink extends StatelessWidget {
  const AccountLink(this.prompt, this.label, this.action, {super.key});
  final String prompt;
  final String label;
  final VoidCallback action;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(prompt, style: const TextStyle(fontSize: 12)),
      TextButton(
        onPressed: action,
        style: TextButton.styleFrom(
          foregroundColor: gold,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          minimumSize: const Size(0, 44),
          textStyle: const TextStyle(fontSize: 12),
        ),
        child: Text(label),
      ),
    ],
  );
}

class SocialOptions extends StatelessWidget {
  const SocialOptions({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      const SizedBox(height: 15),
      const Row(
        children: [
          Expanded(child: Divider(color: Color(0xffdbb84b))),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text('OR'),
          ),
          Expanded(child: Divider(color: Color(0xffdbb84b))),
        ],
      ),
      const SizedBox(height: 13),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final (name, image) in [
            ('Google', 'g'),
            ('Facebook', 'f'),
            ('Apple', 'a'),
          ])
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: IconButton(
                tooltip: 'Continue with $name',
                onPressed: () =>
                    message(context, '$name sign-in is a UI demo.'),
                icon: Image.asset(
                  'assets/img_$image.png',
                  width: 32,
                  height: 32,
                ),
              ),
            ),
        ],
      ),
    ],
  );
}

class FormHeading extends StatelessWidget {
  const FormHeading(this.title, this.subtitle, {super.key});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 24),
      Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
      ),
      Text(subtitle),
      const SizedBox(height: 14),
    ],
  );
}
