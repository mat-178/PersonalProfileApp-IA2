/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.Serializable;

/**
 *
 * @author Kamil Fahmi
 */
public class ProfileBean implements Serializable {
    
    private String studentId;
    private String name;
    private String email;
    private String programme;
    private String hobbies;
    private String intro;
    
    public ProfileBean(){
        
    }
    
    public ProfileBean(String studentId, String name, String email, String programme, String hobbies, String intro) {
        this.studentId = studentId;
        this.name = name;
        this.email = email;
        this.programme = programme;
        this.hobbies = hobbies;
        this.intro = intro;
    }
    
    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getProgramme() {
        return programme;
    }

    public void setProgramme(String programme) {
        this.programme = programme;
    }

    public String getHobbies() {
        return hobbies;
    }

    public void setHobbies(String hobbies) {
        this.hobbies = hobbies;
    }

    public String getIntro() {
        return intro;
    }

    public void setIntro(String intro) {
        this.intro = intro;
    }
    
}
