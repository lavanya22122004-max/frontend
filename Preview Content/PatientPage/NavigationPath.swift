//
//  NavigationPath.swift
//  pregcare
//
//  Created by Sail L1 on 01/12/25.
//

import SwiftUI

enum AppRoute: Hashable {
    case login
    case signup
    case profile
    case doctorLogin
    case patdetails
    case patdashboard
    case AnemiaHpGen
    case anemia
    case hypertension
    case nutrition
    case awareness
    case doctorConsult(userName: String)
    case video(trimester: Int)
    case resetpassword
    case editprofile
    case logout
    case doctorlogin
    case upload
    case viewreport
    case patnot
    case hbAssessment
    case bpAssessment
    case doctorconsultview
    case notification
    
    case doctorAnemiaForm(
        hbLevel: String,
        bloodTransfusion: Bool,
        bleedingDisorder: Bool,
        mcv: String,
        mch: String,
        mchc: String,
        rdw: String,
        mentzerLevel: String,
        ironDeficiency: Bool,
        ironResult: String,
        doctorNote: String
    )

    case bpview(
            bpRange: String,
            headache: Bool,
            swelling: Bool,
            visionIssue: Bool,
            systolic: String,
            diastolic: String
        )
    case doclogout
    case nextpage
    
}
struct MainNavigationView: View {
    @State private var path = NavigationPath()
    
 //   @AppStorage("isPatienLoggedIn") var isPatienLoggedIn = false
    
    var body: some View {
        NavigationStack(path: $path) {
            
//            if isPatienLoggedIn {
//                // User already logged in → go to Signup or Home
//                SimpleTabBarView(path: $path)
//            } else {
//                // User not logged in → show welcome
                 
                
                
                WelcomeView(path: $path)
                    .navigationDestination(for: AppRoute.self) { route in
                        switch route {
                            
                            
                        case .login:
                            LoginView(path:$path)
                            
                        case .signup:
                            CreateAccountScreen(path: $path)
                            
                        case .profile:
                            PatientProfileView(path: $path)
                            
                        case .doctorLogin:
                            DoctorDashboardUpdated(path: $path)
                            
                        case .patdetails:
                            PatientDetailsView(path: $path)
                            
                        case .patdashboard:
                            SimpleTabBarView(path: $path)
                            
                        case .AnemiaHpGen:
                            AwarenessHomeView(path:$path)
                            
                        case .anemia:
                            AnemiaInfoView(path:$path)
                            
                        case .hypertension:
                            HypertensionInfoView(path:$path)
                            
                        case .nutrition:
                            NutritionInfoView(path: $path)
                            
                        case .awareness:
                            AwarenessMainView(path:$path)
                            
                        case .doctorConsult(let name):
                            DoctorChatView(path: $path, userName: name)
                            
                        case .video(let trimester):
                            TrimesterWorkoutPage(path: $path, trimester: trimester)
                            
                        case .resetpassword:
                            ResetPasswordView(path:$path)
                            
                        case .editprofile:
                            EditProfilePage(path:$path)
                            
                        case .logout:
                            PatientProfileView(path:$path)
                            
                        case .doctorlogin:
                            DoctorDashboardUpdated(path:$path)
                            
                        case .upload:
                            UploadMedicalRecordView(path:$path)
                            
                        case .viewreport:
                            DoctorReportViewPage(path:$path)
                            
                        case .hbAssessment:
                            AnemiaPage1(path:$path)
                            
                        case .bpAssessment:
                            BPAssessmentPage(path:$path)
                        case .doctorconsultview:
                            DoctorConsultResponseView(path:$path)
                            
                            //                    case .nextpage:
                            //                        MentzerIndexPage(path:$path)
                            
                        case .doctorAnemiaForm(
                            let hbLevel,
                            let bloodTransfusion,
                            let bleedingDisorder,
                            let mcv,
                            let mch,
                            let mchc,
                            let rdw,
                            let mentzerLevel,
                            let ironDeficiency,
                            let ironResult,
                            let doctorNote
                        ):
                            DoctorViewAnemiaForm(path: $path,
                                                 hbLevel: hbLevel,
                                                 bloodTransfusion: bloodTransfusion,
                                                 bleedingDisorder: bleedingDisorder,
                                                 mcv: mcv,
                                                 mch: mch,
                                                 mchc: mchc,
                                                 rdw: rdw,
                                                 mentzerLevel: mentzerLevel,
                                                 ironDeficiency: ironDeficiency,
                                                 ironResult: ironResult,
                                                 doctorNote: doctorNote
                            )
                            
                            
                        case .bpview(
                            let bpRange,
                            let headache,
                            let swelling,
                            let visionIssue,
                            let systolic,
                            let diastolic
                        ):
                            DoctorBPViewPage(
                                path: $path,
                                bpRange: bpRange,
                                headache: headache,
                                swelling: swelling,
                                visionIssue: visionIssue,
                                systolic: systolic,
                                diastolic: diastolic
                            )
                            
                        case .doclogout:
                            DoctorLogoutView(path: $path)
                            
                        case .notification:
                            NotificationPage(path: $path)
                            
                        case .patnot:
                            PatNotificationPage(path: $path)
                        case .nextpage:
                            MentzerIndexPage(path: $path)
                            
                            
                            
                        }
                    }
            }
        }
    }
                                         
