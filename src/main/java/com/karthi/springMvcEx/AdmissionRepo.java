package com.karthi.springMvcEx;

import com.karthi.springMvcEx.model.StudentAdmission;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;

@Repository
public class AdmissionRepo {

    List<StudentAdmission> listOfAdmissions = new ArrayList<>();

    public void save(StudentAdmission admission){
        listOfAdmissions.add(admission);
    }

    public List<StudentAdmission> findAll(){
        return listOfAdmissions;
    }




}
