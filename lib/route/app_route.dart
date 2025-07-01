import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hrflex/models/inventory.dart';
import 'package:hrflex/models/task.dart';
import 'package:hrflex/route/blured_transition.dart';
import 'package:hrflex/route/fade_transition.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/all_attendance/all_attendance_view.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/view_attendace_Record/view_attedance_record_view.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/view_attendance/view_attendance_view.dart';
import 'package:hrflex/screens/Attendance/Company_Attendance/view_shifts/view_shifts_view.dart';
import 'package:hrflex/screens/Leave_Request/add_leave_request/add_leave_request_view.dart';
import 'package:hrflex/screens/Leave_Request/all_leaves/all_leaves_view.dart';
import 'package:hrflex/screens/PopScreens/education_popUp/education_popUp_view.dart';
import 'package:hrflex/screens/PopScreens/experience_popUp/experience_popUp_view.dart';
import 'package:hrflex/screens/PopScreens/skill_popUp/skill_popUp_view.dart';
import 'package:hrflex/screens/SplashScreen/splash_screen_view.dart';
import 'package:hrflex/screens/Tasks/CreateTask/create_task_view.dart';
import 'package:hrflex/screens/Tasks/ViewAllTask/view_all_task_view.dart';
import 'package:hrflex/screens/WelcomeScreen/welcome_view.dart';
import 'package:hrflex/screens/add_employee/add_employee_view.dart';
import 'package:hrflex/screens/company_home/company_home.dart';
import 'package:hrflex/screens/employee/dashboard_employee/dashboard_employee_view.dart';
import 'package:hrflex/screens/employee/employee.dart';
import 'package:hrflex/screens/inital_setup/add_location/add_location_view.dart';
import 'package:hrflex/screens/inital_setup/company_info_screen/company_info_view.dart';
import 'package:hrflex/screens/inital_setup/google%20location/google_location_view.dart';
import 'package:hrflex/screens/inital_setup/google%20location/search/search_view.dart';
import 'package:hrflex/screens/inital_setup/inital_setup_screen/company_inital_setup_view.dart';
import 'package:hrflex/screens/company_signIn/company_signIn_view.dart';
import 'package:hrflex/screens/company_signUp/company_signUp_view.dart';
import 'package:hrflex/screens/defaultScreen/default_view.dart';
import 'package:hrflex/screens/employee_signin/employee_signIn_view.dart';
import 'package:hrflex/screens/forgot_password/forgot_password_view.dart';
import 'package:hrflex/screens/inital_setup/manual_location/location_detail_view.dart';
import 'package:hrflex/screens/inital_setup/manual_location/shift_add_screen/shift_add_view.dart';
import 'package:hrflex/screens/inventory/assigned_inventory.dart/assigned_inventory_view.dart';
import 'package:hrflex/screens/inventory/create_inventory/create_inventory_view.dart';
import 'package:hrflex/screens/inventory/view_all_inventory/view_inventory_view.dart';
import 'package:hrflex/screens/message/monitor_message/monitor_message_view.dart';
import 'package:hrflex/screens/message/new_recruitment/new_recruitment_view.dart';
import 'package:hrflex/screens/notification/notification_view.dart';
import 'package:hrflex/screens/onboarding_Screen/onboard_view.dart';
import 'package:hrflex/screens/one_to_one_message/one_to_one_message_view.dart';
import 'package:hrflex/screens/otp_verfication/otp_verfication_view.dart';
import 'package:hrflex/screens/Leave_Request/all_leave_request/all_request_leave_view.dart';
import 'package:hrflex/screens/subscription_screen/subscription_view.dart';
import 'package:hrflex/screens/ticking/create_ticket/create_ticket_view.dart';
import 'package:hrflex/screens/ticking/view_ticket/view_ticket_view.dart';
import 'package:hrflex/screens/view_employee/view_employee_view.dart';

import '../screens/PopScreens/welcome/welcome_view.dart';

class AppRoute {
  static Route onGeneratePageRoute(RouteSettings settings) {
    switch (settings.name) {
      case "/":
        return MaterialPageRoute(builder: (_) => const SplashScreenView());
      case "/welcome":
        return MaterialPageRoute(builder: (_) => const WelcomeView());
      case "/employee_signin":
        return MaterialPageRoute(builder: (_) => const EmployeeSigninView());
      case "/company_signIn":
        return MaterialPageRoute(builder: (_) => const CompanySigninView());
      case "/company_signUp":
        return MaterialPageRoute(builder: (_) => const CompanySignupView());
      case "/company_home":
        return MaterialPageRoute(builder: (_) => const CompanyHome());
      case "/onboarding":
        return MaterialPageRoute(builder: (_) => const OnboardView());
      case "/forgot_password":
        return MaterialPageRoute(builder: (_) => const ForgotPasswordView());
      case "/modirator_view":
        return MaterialPageRoute(builder: (_) => MonitorMessageView());
      case "/edit_attendance":
        Map<String, dynamic> role = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
            builder: (_) => ViewAttendanceView(role['role']));

      case "/otp_verification":
        Map<String, dynamic> message =
            settings.arguments as Map<String, dynamic>;
        log(message["message"].toString());
        return MaterialPageRoute(
            builder: (_) => OtpVerficationView(email: message["message"]));

      case "/company_inital_setup":
        return MaterialPageRoute(
            builder: (_) => const CompanyInitalSetupView());

      case "/add_employee":
        return MaterialPageRoute(builder: (_) => const AddEmployeeView());

      case "/all_request_leave":
        return MaterialPageRoute(builder: (_) => const AllRequestLeaveView());

      case "/add_request_leave":
        return MaterialPageRoute(builder: (_) => const AddLeaveRequestView());

      case "/company_info":
        return MaterialPageRoute(builder: (_) => const CompanyInfoView());
      case "/add_location":
        return MaterialPageRoute(builder: (_) => const AddLocationView());

      case "/new_recruitment":
        Map<String, dynamic> role = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
            builder: (_) => NewRecruitmentView(role['role']));

      case "/google_location":
        return MaterialPageRoute(builder: (_) => const GoogleLocationView());
      case "/employee":
        return MaterialPageRoute(builder: (_) => const Employee());
      case "/all_leaves":
        return MaterialPageRoute(builder: (_) => const AllLeavesView());

      case "/create_ticket":
        Map<String, dynamic> role = settings.arguments as Map<String, dynamic>;

        return MaterialPageRoute(
            builder: (_) => CreateTicketView(role['role']));

      case "/view_ticket":
        Map<String, dynamic> role = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(builder: (_) => ViewTicketView(role['role']));

      case "/view_inventory":
        Map<String, dynamic> role = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
            builder: (_) => ViewInventoryView(role: role['role']));
      case "/view_assigned_inventory":
        return MaterialPageRoute(builder: (_) => const AssignedInventoryView());

      case "/employee_dashboard":
        return MaterialPageRoute(builder: (_) => DashboardEmployeeView());

      case "/create_inventory":
        final args = settings.arguments as Map<String, dynamic>?;
        final inventoryData = args != null && args['inventory'] is Inventory
            ? args['inventory'] as Inventory
            : null;
        return MaterialPageRoute(
            builder: (_) => CreateInventoryView(inventoryData));

      case "/subscription_screen":
        return MaterialPageRoute(builder: (_) => const SubscriptionView());


        
      case "/notification_screen":
        return MaterialPageRoute(builder: (_) => const NotificationView());

      // case "/assigned inventory":
      //   return MaterialPageRoute(builder: (_) => const AssignedInventoryView());

      case "/create_task":
        final args = settings.arguments as Map<String, dynamic>?;
        final taskData =
            args != null && args['task'] is Task ? args['task'] as Task : null;
        return MaterialPageRoute(builder: (_) => CreateTaskView(taskData));

      case "/all_task":
        Map<String, dynamic> role = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(builder: (_) => ViewAllTaskView(role['role']));

      case "/view_employee":
        Map<String, dynamic> data = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
            builder: (_) => ViewEmployeeView(
                  list: data['list'],
                  title: data['title'],
                ));

      case "/view_record":
        Map<String, dynamic> employeeAttendance =
            settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
            builder: (_) => ViewAttedanceRecordView(
                employeeAttendance['EmployeeAttendance']));

      case "/view_shifts":
        Map<String, dynamic> data = settings.arguments as Map<String, dynamic>;

        return MaterialPageRoute(
            builder: (_) => ViewShiftsView(data['role'], data['shifts']));

      case "/one_to_one_chat_screen":
        Map<String, dynamic> data = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
            builder: (_) => OneToOneMessageView(data['room'], data['role']));

      case "/all_attendance":
        return MaterialPageRoute(builder: (_) => AllAttendanceView());

      case "/location_detail":
        Map<String, dynamic> message =
            settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) =>
              LocationDetailView(message['coordinates'], message['address']),
        );
      case "/sift_add":
        return createRouteFadeBackground(const ShiftAddView());
      case "/experince_popUp":
        return createRouteFadeBackground(ExperiencePopupView());
      case "/education_popUp":
        return createRouteFadeBackground(const EducationPopupView());
      case "/skill_popUp":
        return createRouteFadeBackground(const SkillPopupView());

      case "/SearchView":
        return createRouteFadeBackground(const SearchView());

      case "/welcome_popUp":
        Map<String, dynamic> message =
            settings.arguments as Map<String, dynamic>;

        return createRouteBlurredBackground(WelcomePopUpView(
            message['from'],
            message['to'],
            message['icon'],
            message['title'],
            message['subtitle']));
      default:
        return MaterialPageRoute(builder: (_) => const DefaultView());
    }
  }
}
