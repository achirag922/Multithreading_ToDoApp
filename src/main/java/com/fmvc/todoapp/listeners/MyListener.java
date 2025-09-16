package com.fmvc.todoapp.listeners;

import com.fmvc.todoapp.entities.todo;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;

import java.util.ArrayList;
import java.util.List;

public class MyListener implements ServletContextListener {


    @Override
    public void contextInitialized(ServletContextEvent sce) {

    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("Context created....");
        List<todo> list = new ArrayList<todo>();
        ServletContext context = sce.getServletContext();
        context.setAttribute("list", list);
    }
}
