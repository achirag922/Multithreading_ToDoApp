package com.fmvc.todoapp.entities;

import java.util.Date;

public class todo {


    public String getToDoTitle() {
        return toDoTitle;
    }

    public todo() {
    }

    @Override
    public String toString() {
        return this.getToDoTitle()+" : "+this.getToDoContent();
    }

    public void setToDoTitle(String toDoTitle) {
        this.toDoTitle = toDoTitle;
    }

    public String getToDoContent() {
        return toDoContent;
    }

    public void setToDoContent(String toDoContent) {
        this.toDoContent = toDoContent;
    }

    public Date getToDoDate() {
        return toDoDate;
    }

    public void setToDoDate(Date toDoDate) {
        this.toDoDate = toDoDate;
    }

    public todo(String toDoTitle, String toDoContent, Date toDoDate) {
        this.toDoTitle = toDoTitle;
        this.toDoContent = toDoContent;
        this.toDoDate = toDoDate;
    }

    private String toDoTitle;
    private String toDoContent;
    private Date toDoDate;
}
