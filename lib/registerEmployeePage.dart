import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hazari/CommonData.dart';

class RegisterEmployeePage extends StatefulWidget {
  final empName;
  final empEmail;
  final empRole;
  final canSupervisorMark;
  final editMode;

  const RegisterEmployeePage({
    super.key,
    this.empName,
    this.empEmail,
    this.empRole,
    this.canSupervisorMark,
    this.editMode = false,
  });

  @override
  State<RegisterEmployeePage> createState() => _RegisterEmployeePageState();
}

class _RegisterEmployeePageState extends State<RegisterEmployeePage> {
  final TextEditingController _empNameTEC = TextEditingController();
  final TextEditingController _emailTEC = TextEditingController();
  final _empNameFN = FocusNode();
  final _emailFN = FocusNode();
  final _formKey = GlobalKey<FormState>();
  UserRole? _selectedRole;
  bool? _canSupervisorMark = false;

  void registerEmployee() {
    addedEmps.removeWhere((emp) => emp['email'] == widget.empEmail);
    final emp = {
      'name': _empNameTEC.text.trim(),
      'email': _emailTEC.text.trim(),
      'role': _selectedRole,
      'canSupervisorMark': _canSupervisorMark
    };
    addedEmps.add(emp);
  }

  @override
  void dispose() {
    _empNameTEC.dispose();
    _emailTEC.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.editMode) {
        _empNameTEC.text = widget.empName;
        _emailTEC.text = widget.empEmail;
        _selectedRole = widget.empRole;
        _canSupervisorMark = widget.canSupervisorMark;
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Theme.of(context).scaffoldBackgroundColor,
        statusBarIconBrightness: Theme.of(context).brightness == Brightness.dark
            ? Brightness.light
            : Brightness.dark,
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 48,
                  bottom: 0,
                  left: 24,
                  right: 24,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Theme.of(context).brightness == Brightness.dark
                          ? ColorFiltered(
                              colorFilter: ColorFilter.matrix(<double>[
                                1, 0, 0, 0, 255, // Red: 1x + 30
                                0, 1, 0, 0, 255, // Green: 1x + 30
                                0, 0, 1, 0, 255, // Blue: 1x + 30
                                0, 0, 0, 1, 0, // Alpha: 1x + 0
                              ]),
                              child: Image.asset(
                                'assets/app_icon.png',
                                width: 48,
                                height: 48,
                              ),
                            )
                          : Image.asset(
                              "assets/app_icon.png",
                              width: 48,
                              height: 48,
                            ),
                      SizedBox(height: 32),
                      Text(
                        "Register an employee",
                        style: TextStyle(
                          fontFamily: 'ProductSans',
                          fontSize: 32,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Fill the form below to register an employee",
                        style: TextStyle(
                          fontFamily: 'ProductSans',
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 32),
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        controller: _empNameTEC,
                        focusNode: _empNameFN,
                        textCapitalization: TextCapitalization.words,
                        inputFormatters: [LengthLimitingTextInputFormatter(32)],
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) {
                          FocusScope.of(context).requestFocus(_emailFN);
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Employee name",
                        ),
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          } else if (value.length < 10) {
                            return "Invalid email address";
                          } else if (!widget.editMode &&
                              addedEmps.any((emp) => emp['email'] == value)) {
                            return "Employee with this email already exists";
                          }
                          return null;
                        },
                        focusNode: _emailFN,
                        controller: _emailTEC,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Email address",
                        ),
                      ),
                      SizedBox(height: 26),
                      Text(
                        "Role",
                        style: TextStyle(
                          fontFamily: 'ProductSans',
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Select a role for this employee:",
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: "ProductSans"
                        ),
                      ),
                      SizedBox(height: 16),
                      RadioListTile<UserRole>(
                        title: Text('Admin – Full control'),
                        subtitle: Text('Admins can add/remove/edit employees and their attendance records. They can also rename & delete this business.'),
                        value: UserRole.admin,
                        groupValue: _selectedRole,
                        onChanged: (UserRole? value) {
                          setState(() {
                            _selectedRole = value;
                          });
                        },
                      ),
                      RadioListTile<UserRole>(
                        title: Text('Supervisor'),
                        subtitle: Text("Supervisors can view the attendance records of all employees but cannot make any changes to them."),
                        value: UserRole.supervisor,
                        groupValue: _selectedRole,
                        onChanged: (UserRole? value) {
                          setState(() {
                            _selectedRole = value;
                          });
                        },
                      ),
                      RadioListTile<UserRole>(
                        title: Text('Employee'),
                        subtitle: Text("Can only mark and view his/her own attendance."),
                        value: UserRole.employee,
                        groupValue: _selectedRole,
                        onChanged: (UserRole? value) {
                          setState(() {
                            _selectedRole = value;
                          });
                        },
                      ),

                      const SizedBox(height: 20),

                      if (_selectedRole == UserRole.supervisor)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Is this supervisor expected to mark their own attendance regularly, just like other employees?',
                              style: TextStyle(fontSize: 16, fontFamily: "ProductSans"),
                            ),
                            const SizedBox(height: 10),
                            RadioListTile<bool>(
                              title: Text('Yes'),
                              value: true,
                              groupValue: _canSupervisorMark,
                              onChanged: (bool? value) {
                                setState(() {
                                  _canSupervisorMark = value;
                                });
                              },
                            ),
                            RadioListTile<bool>(
                              title: Text('No'),
                              value: false,
                              groupValue: _canSupervisorMark,
                              onChanged: (bool? value) {
                                setState(() {
                                  _canSupervisorMark = value;
                                });
                              },
                            ),
                          ],
                        ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 24, left: 12, bottom: 48),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        (widget.editMode ? "Discard changes" : "Back"),
                        style: TextStyle(fontFamily: 'ProductSans'),
                      ),
                    ),
                    FilledButton(
                      onPressed: () {
                        bool allWell = true;
                        allWell = _formKey.currentState!.validate();
                        if (!allWell) return;
                        final otpPageArgs = {
                          'email': _emailTEC.text,
                          'callback': () {
                            registerEmployee();
                            Navigator.popUntil(context, (route){
                              return route.settings.name == AppRoutes.employeeList;
                            });
                          },
                        };

                        if (!widget.editMode) {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.otp, // Use your named route
                            arguments: otpPageArgs,
                          );
                        } else if (_emailTEC.text != widget.empEmail) {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.otp, // Use your named route
                            arguments: otpPageArgs,
                          );
                        } else {
                          registerEmployee();
                          Navigator.pop(context);
                        }
                      },
                      child: Text(
                        (widget.editMode
                            ? "Save changes"
                            : "Register"),
                        style: TextStyle(fontFamily: 'ProductSans'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
