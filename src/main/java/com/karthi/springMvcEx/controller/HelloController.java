package com.karthi.springMvcEx.controller;

import com.karthi.springMvcEx.AdmissionService;
import com.karthi.springMvcEx.model.StudentAdmission;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import java.util.Date;

@Controller
public class HelloController {

    @Autowired
    AdmissionService service;


    @RequestMapping({"/","index"})
    public ModelAndView landingPage(ModelAndView mv){
        mv.addObject("institutionName","Gopal");
        mv.addObject("admissionUrl","/admission-form");
        mv.addObject("tagline","This is the best gopal institution");
        mv.setViewName("index");
        return mv;
    }

    @RequestMapping("/admission-form")
    public  ModelAndView admissionForm(ModelAndView mv){
        mv.addObject("institutionName","Gopal");
        mv.addObject("admissionUrl","/admission-form");
        mv.addObject("tagline","This is the best gopal institution");
        mv.addObject("currentYear",new Date().getYear());
        mv.addObject("formAction", "/submit");
        mv.setViewName("admissionForm");
        return mv;
    }

    @RequestMapping("/submit")
    public ModelAndView submit(@ModelAttribute StudentAdmission admission, ModelAndView mv){
        System.out.println("submit");
        System.out.println("admission: "+admission);

        if (admission.getEmail() == null){
            mv.addObject("institutionName","Gopal");
            mv.addObject("admissionUrl","/admission-form");
            mv.addObject("tagline","This is the best gopal institution");
            mv.addObject("currentYear",new Date().getYear());
            mv.addObject("formAction", "/submit");
            mv.addObject("admissions",service.getAdmissions());
            mv.setViewName("all-admissions");
            return mv;
        }

        service.saveAdmission(admission);
        mv.addObject("institutionName","Gopal");
        mv.addObject("admissionUrl","/admission-form");
        mv.addObject("tagline","This is the best gopal institution");
        mv.addObject("currentYear",new Date().getYear());
        mv.addObject("formAction", "/submit");
        mv.addObject("admissions",service.getAdmissions());
        mv.setViewName("all-admissions");
        return mv;
    }




}
