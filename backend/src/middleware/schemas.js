const Joi = require('joi');

// Auth validation schemas
const registerSchema = Joi.object({
  fullName: Joi.string().required().min(2).max(50),
  email: Joi.string().email().required(),
  password: Joi.string().required().min(6).max(50)
});

const loginSchema = Joi.object({
  email: Joi.string().email().required(),
  password: Joi.string().required()
});

// Task validation schemas
const taskSchema = Joi.object({
  title: Joi.string().required().min(3).max(100),
  description: Joi.string().max(500),
  status: Joi.string().valid('pending', 'in-progress', 'completed'),
  priority: Joi.string().valid('low', 'medium', 'high'),
  dueDate: Joi.date()
});

const updateTaskSchema = Joi.object({
  title: Joi.string().min(3).max(100),
  description: Joi.string().max(500),
  status: Joi.string().valid('pending', 'in-progress', 'completed'),
  priority: Joi.string().valid('low', 'medium', 'high'),
  dueDate: Joi.date()
}).min(1);

module.exports = {
  registerSchema,
  loginSchema,
  taskSchema,
  updateTaskSchema
};
