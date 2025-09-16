package com.fmvc.todoapp.controllers;

import com.fmvc.todoapp.entities.todo;
import jakarta.servlet.ServletContext;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

//com.fmvc.todoapp.controllers
@Controller
public class HomeContoller {

    @Autowired
    ServletContext context;

    private final ServletContext servletContext;

    public HomeContoller(ServletContext servletContext) {
        this.servletContext = servletContext;
    }

    @RequestMapping("/home")
    public String home(Model m){
        String str="home";
        m.addAttribute("page",str);
        List<todo> list = (List<todo>) context.getAttribute("list");
        m.addAttribute("todos",list);
        return "home";
    }

    @RequestMapping("/add")
    public String addToto(Model m){
        todo t = new todo();
        m.addAttribute("page","add");
        m.addAttribute("todo",t);
        return "home";
    }

    @RequestMapping(value = "saveToDo", method = RequestMethod.POST)
    public String saveToDo(@ModelAttribute("todo") todo t, Model m){
        System.out.println(t);
        t.setToDoDate(new Date());
        List<todo> list = (List<todo>) context.getAttribute("list");
        if(list==null){
            list=new ArrayList<>();
            context.setAttribute("list",list);
        }
        list.add(t);
        m.addAttribute("msg","Successfully added....");
        return "home";
    }
}
