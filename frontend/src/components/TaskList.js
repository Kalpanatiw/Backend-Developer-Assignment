import React from 'react';
import '../styles/TaskList.css';

function TaskList({ tasks, onEdit, onDelete }) {
  const getStatusColor = (status) => {
    const colors = {
      'pending': '#ff9800',
      'in-progress': '#2196f3',
      'completed': '#4caf50'
    };
    return colors[status] || '#999';
  };

  const getPriorityEmoji = (priority) => {
    const emojis = {
      'low': '🔵',
      'medium': '🟡',
      'high': '🔴'
    };
    return emojis[priority] || '';
  };

  const formatDate = (dateString) => {
    if (!dateString) return '-';
    return new Date(dateString).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'short',
      day: 'numeric'
    });
  };

  return (
    <div className="task-list">
      {tasks.map((task) => (
        <div key={task._id} className="task-card">
          <div className="task-header">
            <h3>{task.title}</h3>
            <div className="task-meta">
              <span 
                className="status-badge"
                style={{ backgroundColor: getStatusColor(task.status) }}
              >
                {task.status}
              </span>
              <span className="priority-badge">
                {getPriorityEmoji(task.priority)} {task.priority}
              </span>
            </div>
          </div>

          {task.description && (
            <p className="task-description">{task.description}</p>
          )}

          <div className="task-footer">
            <span className="task-date">
              📅 {formatDate(task.dueDate)}
            </span>
            <div className="task-actions">
              <button 
                onClick={() => onEdit(task)}
                className="edit-btn"
              >
                ✏️ Edit
              </button>
              <button 
                onClick={() => onDelete(task._id)}
                className="delete-btn"
              >
                🗑️ Delete
              </button>
            </div>
          </div>
        </div>
      ))}
    </div>
  );
}

export default TaskList;
