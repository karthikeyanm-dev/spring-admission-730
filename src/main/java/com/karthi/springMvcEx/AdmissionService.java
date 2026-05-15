package com.karthi.springMvcEx;

import com.karthi.springMvcEx.model.StudentAdmission;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AdmissionService {

    @Autowired
    private AdmissionRepo  admissionRepo;

    public void saveAdmission(StudentAdmission admission){
        admissionRepo.save(admission);
    }

    public List<StudentAdmission> getAdmissions(){
        return  admissionRepo.findAll();
    }
}
